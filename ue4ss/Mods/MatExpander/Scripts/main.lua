local materials = require("Materials")
local packs = require("MaterialPacks")
local UEHelpers = require("UEHelpers")

local index_of = {}
for i, p in ipairs(materials) do index_of[p] = i end

local LIB_PATH = "/Game/LevelEditor/PackageAssets/MultiplayerLevelEditor/UI/Data/MaterialSelection/MaterialCategories_Library.MaterialCategories_Library"
local CATEGORY_CLASS_PATH = "/Game/LevelEditor/PackageAssets/MultiplayerLevelEditor/UI/Data/MaterialSelection/PDA_MaterialCategory.PDA_MaterialCategory_C"

local PACK_MARKER_PREFIX = "MatExpanderPack"

local CUSTOM_ENUM_VALUE = 6

local function pack_marker(n)
    return PACK_MARKER_PREFIX .. tostring(n)
end

local DEV_HELPERS = true

local function log(msg)
    print("[MatExpander] " .. tostring(msg))
end

local function safe(fn, ...)
    local ok, ret = pcall(fn, ...)
    if not ok then return nil, tostring(ret) end
    return ret
end

local function unwrap(v)
    if v == nil then return nil end
    local ok, inner = pcall(function() return v:get() end)
    if ok then return inner end
    return v
end

local function full_name(obj)
    if obj == nil then return "nil" end
    return tostring(safe(function() return obj:GetFullName() end))
end

local function valid(obj)
    if obj == nil then return false end
    return safe(function() return obj:IsValid() end) == true
end

local function is_live(obj)
    return full_name(obj):find("/Engine/Transient") ~= nil
end

local function asset_path(material)
    local n = full_name(material)
    return n:match("(/Game/%S+)") or n
end

local function color_for(index)
    local h = (index * 0.618034) % 1.0
    local s, v = 0.70, 0.95
    local i = math.floor(h * 6)
    local f = h * 6 - i
    local p = v * (1 - s)
    local q = v * (1 - f * s)
    local t = v * (1 - (1 - f) * s)
    local r, g, b
    if i == 0 then r, g, b = v, t, p
    elseif i == 1 then r, g, b = q, v, p
    elseif i == 2 then r, g, b = p, v, t
    elseif i == 3 then r, g, b = p, q, v
    elseif i == 4 then r, g, b = t, p, v
    else r, g, b = v, p, q end
    local function lin(c)
        if c <= 0.04045 then return c / 12.92 end
        return ((c + 0.055) / 1.055) ^ 2.4
    end
    return { R = lin(r), G = lin(g), B = lin(b), A = 1.0 }
end

local function get_library()
    return safe(LoadAsset, LIB_PATH)
end

local function get_text(s)
    local tl = safe(StaticFindObject, "/Script/Engine.Default__KismetTextLibrary")
    if not valid(tl) then return nil end
    return safe(function() return tl:Conv_StringToText(s) end)
end

local last_missing = nil
local stall = 0
local summary = { present = 0, added = 0, missing = 0 }

local numbers = {}
local numbers_visible = true

local function find_custom(cats, n)
    local marker = pack_marker(n)
    local count = safe(function() return #cats end) or 0
    for i = 1, count do
        local c = safe(function() return cats[i] end)
        if valid(c) and full_name(c):find(marker, 1, true) then
            return c
        end
    end
    return nil
end

local function make_custom(lib, cats, n, label)
    local marker = pack_marker(n)
    local cls = safe(StaticFindObject, CATEGORY_CLASS_PATH)
    if not valid(cls) then
        log("category class not found: " .. CATEGORY_CLASS_PATH)
        return nil
    end
    local cat = safe(StaticConstructObject, cls, lib, FName(marker))
    if not valid(cat) then
        log("StaticConstructObject failed for " .. label)
        return nil
    end

    local text = get_text(label)
    if text ~= nil then
        local ok = pcall(function() cat.MaterialName = text end)
        log("set MaterialName = " .. label .. ": " .. tostring(ok))
    else
        log("could not make the FText label for " .. label)
    end

    pcall(function() cat.MaterialCategory = CUSTOM_ENUM_VALUE end)

    pcall(function() cat.ColorMaterialMap:Empty() end)
    pcall(function() cat.ColorColorMap:Empty() end)
    pcall(function() cat.ColorPreviewTextureMap:Empty() end)

    local ok = pcall(function() cats[#cats + 1] = cat end)
    if not ok then
        log("could not append " .. label .. " to the array")
        return nil
    end
    log("created " .. label .. " (" .. full_name(cat) .. ")")
    return cat
end

local function inject_once(verbose)
    local lib = get_library()
    if not valid(lib) then
        if verbose then log("library not loaded") end
        return #materials, false
    end
    local cats = safe(function() return lib.BallestMaterialCategories end)
    if cats == nil then return #materials, false end

    local existing = {}
    local cat_count = safe(function() return #cats end) or 0
    for i = 1, cat_count do
        local c = safe(function() return cats[i] end)
        if valid(c) then
            pcall(function()
                c.ColorMaterialMap:ForEach(function(k, v)
                    local m = unwrap(v)
                    if valid(m) then existing[asset_path(m)] = true end
                end)
            end)
        end
    end

    local bundles = {}
    for n, pack in ipairs(packs) do
        local cat = find_custom(cats, n)
        if not valid(cat) then
            local needed = false
            for _, path in ipairs(pack.paths) do
                if not existing[path] then needed = true; break end
            end
            if needed then
                cat = make_custom(lib, cats, n, pack.name)
            end
        end
        if valid(cat) then
            local marker = pack_marker(n)
            if numbers[marker] == nil then numbers[marker] = {} end
            local st = { cat = cat, marker = marker, name = pack.name, used = {}, next_key = 0 }
            pcall(function()
                cat.ColorMaterialMap:ForEach(function(k, v)
                    st.used[unwrap(k)] = true
                end)
            end)
            bundles[n] = st
        end
    end

    local function free_key(st)
        while st.next_key <= 255 do
            local k = st.next_key
            st.next_key = st.next_key + 1
            if not st.used[k] then return k end
        end
        return nil
    end
    local added, present, missing = 0, 0, 0
    for n, pack in ipairs(packs) do
        local st = bundles[n]
        for _, path in ipairs(pack.paths) do
            if existing[path] then
                present = present + 1
            else
                local mat = safe(LoadAsset, path)
                if not valid(mat) then

                    mat = safe(StaticFindObject, path)
                end
                if not valid(mat) or st == nil then
                    missing = missing + 1
                else
                    local key = free_key(st)
                    local okM = false
                    if key ~= nil then
                        okM = pcall(function() st.cat.ColorMaterialMap:Add(key, mat) end)
                    end
                    if okM then
                        st.used[key] = true
                        local idx = index_of[path] or (key + 1)
                        numbers[st.marker][key] = idx
                        pcall(function() st.cat.ColorColorMap:Add(key, color_for(idx)) end)
                        added = added + 1
                    else
                        missing = missing + 1
                    end
                end
            end
        end
    end

    if verbose or added > 0 or missing ~= last_missing then
        for n, st in pairs(bundles) do
            local count = 0
            pcall(function() st.cat.ColorMaterialMap:ForEach(function() count = count + 1 end) end)
            log(string.format("%s: entries=%d", st.name, count))
        end
        log(string.format("packs: added=%d present=%d missing=%d (of %d)",
            added, present, missing, #materials))
    end
    summary.present, summary.added, summary.missing = present, added, missing
    return missing, true
end

local function add_number_to_tile(container, label)
    local wt = safe(function() return container.WidgetTree end)
    if wt == nil then return false, "no widget tree" end
    local root = safe(function() return wt.RootWidget end)
    if root == nil then return false, "no root widget" end
    local rootname = full_name(root)

    local count = safe(function() return root:GetChildrenCount() end) or 0
    local tb = nil
    for i = 0, count - 1 do
        local child = safe(function() return root:GetChildAt(i) end)
        if valid(child) and full_name(child):find("MatExpanderNum", 1, true) then
            tb = child
            break
        end
    end
    if tb == nil then
        local cls = safe(StaticFindObject, "/Script/UMG.TextBlock")
        if not valid(cls) then return false, "no TextBlock class" end
        tb = safe(StaticConstructObject, cls, wt, FName("MatExpanderNum"))
        if not valid(tb) then return false, "could not create TextBlock" end
        local ok = pcall(function()
            if rootname:find("CanvasPanel", 1, true) then
                root:AddChildToCanvas(tb)
            else
                root:AddChild(tb)
            end
        end)
        if not ok then return false, "could not add TextBlock to " .. rootname end
    end
    local text = get_text(label)
    if text ~= nil then pcall(function() tb:SetText(text) end) end
    pcall(function() tb:SetFontSize(10) end)
    return true
end

local function marker_of_tile(tile, picker)
    local data = unwrap(safe(function() return tile.BallestMaterialData end))
    if valid(data) then
        local m = full_name(data):match("(MatExpanderPack%d+)")
        if m then return m end
    end
    local cb = safe(function() return picker.CB_MaterialType end)
    if valid(cb) then
        local sel = tostring(safe(function() return cb:GetSelectedOption() end))
        for n, pack in ipairs(packs) do
            if sel == pack.name then return pack_marker(n) end
        end
    end
    return nil
end

local function number_tiles(picker)
    local box = safe(function() return picker.WB_MaterialPicker end)
    if not valid(box) then return 0 end
    local n = safe(function() return box:GetChildrenCount() end) or 0
    local done, lastErr = 0, nil
    for i = 0, n - 1 do
        local tile = safe(function() return box:GetChildAt(i) end)
        if valid(tile) then
            local raw = safe(function() return tile.ActiveColor end)
            local key = tonumber(tostring(unwrap(raw)))
            local marker = marker_of_tile(tile, picker)
            local num = nil
            if marker and key ~= nil and numbers[marker] then
                num = numbers[marker][key]
            end
            num = num or ((key or -1) + 1)
            local label = numbers_visible and tostring(num) or ""
            local ok, err = add_number_to_tile(tile, label)
            if ok then done = done + 1 else lastErr = err end
        end
    end
    log(string.format("numbered %d/%d tiles%s", done, n,
        lastErr and (" (last error: " .. tostring(lastErr) .. ")") or ""))
    return done
end

local function number_live_pickers()
    local list = safe(function() return FindAllOf("WBP_CustomizeMaterial_C") end)
    if list == nil then return 0 end
    local total = 0
    for _, w in ipairs(list) do
        if valid(w) and is_live(w) then
            total = total + (safe(number_tiles, w) or 0)
        end
    end
    return total
end

local function refresh_live_pickers()
    local list = safe(function() return FindAllOf("WBP_CustomizeMaterial_C") end)
    if list == nil then return 0 end
    local refreshed = 0
    for _, w in ipairs(list) do
        if valid(w) and is_live(w) then

            pcall(function() w:SetupCB(w.MaterialCategories) end)
            if pcall(function() w:RefreshMaterialPicker(false) end) then
                refreshed = refreshed + 1
                pcall(number_tiles, w)
            end
        end
    end
    return refreshed
end

local retries_left = 0

local function inject_pass(verbose)
    local missing, lib_ready = inject_once(verbose)
    if summary.added > 0 then
        log("refreshed pickers: " .. tostring(refresh_live_pickers()))
    end
    if missing > 0 and retries_left > 0 then

        if lib_ready and last_missing ~= nil and missing >= last_missing then
            stall = stall + 1
        else
            stall = 0
        end
        last_missing = missing
        if stall >= 3 then
            log("no progress - stopping retries (F8 or console 'matexpand' to retry)")
            return
        end
        retries_left = retries_left - 1
        log("retrying in 10s (" .. retries_left .. " retries left)")
        if ExecuteInGameThreadWithDelay then
            ExecuteInGameThreadWithDelay(10000, function()
                ExecuteInGameThread(function() pcall(inject_pass, false) end)
            end)
        end
    else
        log("=== injection finished ===")
    end
end

local started = false
local function start()
    if started then return end
    started = true
    retries_left = 60
    inject_pass(true)
end

if ExecuteInGameThread then
    ExecuteInGameThread(start)
else
    start()
end

RegisterKeyBind(Key.F8, function()
    local fn = function()
        numbers_visible = not numbers_visible
        number_live_pickers()
        log("tile numbers " .. (numbers_visible and "on" or "off"))
    end
    if ExecuteInGameThread then ExecuteInGameThread(fn) else fn() end
end)
RegisterConsoleCommandHandler("matexpand", function()
    retries_left = 60
    stall = 0
    inject_pass(true)
    number_live_pickers()
    return true
end)

log("loaded (F8 toggles the tile numbers; console 'matexpand' re-runs the injection)")

if DEV_HELPERS then

    RegisterKeyBind(Key.F2, function()
        local fn = function()
            local function live(cls)
                local out = {}
                for _, w in ipairs(FindAllOf(cls) or {}) do
                    if w:IsValid() and w:GetFullName():find("/Engine/Transient") then out[#out + 1] = w end
                end
                return out
            end
            local md = live("W_MeshMaterialData_C")
            log("F2: live W_MeshMaterialData = " .. #md)
            for i, w in ipairs(live("WBP_CustomizeMaterial_C")) do
                local box = w.WB_MaterialPicker
                if box ~= nil and box:IsValid() then
                    log(string.format("F2: customize[%d] swatches=%d", i, box:GetChildrenCount()))
                end
            end
        end
        if ExecuteInGameThread then ExecuteInGameThread(fn) else fn() end
    end)
end
