Ballest Material Expansion (UE4SS)
==========================

![Screenshot](image.webp)


UE4SS 4.0.0 (for Unreal Engine 5.8) plus the MatExpander mod, preinstalled and
enabled. You do NOT need to install UE4SS separately - it is included.

Translations: README_ES.txt (Español), README_FR.txt (Français),
README_DE.txt (Deutsch), README_PT-BR.txt (Português), README_RU.txt (Русский).
The English README is the canonical one.

What it does
------------
Adds the material packs of the custom Ballest Editor to the finish dropdown in
the in-game level editor's material picker:

    Ball Skins, Environment: Instances, Stadium, Pack: Skatepark, ...

29 categories, each holding that pack's materials (495 materials in total).
Materials that already exist in the game's own categories (Smooth, Rough,
Glossy, Concrete, Tiled, Emissive, Special) are not duplicated in the packs.
Every swatch tile is numbered with its material index, and F8 toggles those
numbers on and off.


What's inside
-------------
  dwmapi.dll                       UE4SS loader (goes next to the game exe)
  ue4ss\UE4SS.dll                  UE4SS 4.0.0
  ue4ss\UE4SS-settings.ini          settings (unchanged defaults)
  ue4ss\Mods\MatExpander\          the material expansion mod
  ue4ss\Mods\mods.txt               mod list ("MatExpander : 1" = enabled)


Install (fresh - you do NOT already have UE4SS)
-----------------------------------------------
## Download Below
[📥 Download Ballest Material Expander](https://github.com/Baxuvis/Ballest-Material-Expander/releases)


1. Fully close the game.
2. Find the game folder:
      Steam -> right-click "Ballest of Them All" -> Manage -> Browse local files
   then open:  Ballest\Binaries\Win64\
   (typically C:\Program Files (x86)\Steam\steamapps\common\
    Ballest of Them All\Ballest\Binaries\Win64\)
3. Copy  dwmapi.dll  and the  ue4ss  folder from this zip into that Win64
   folder, so you end up with:
        ...\Binaries\Win64\dwmapi.dll
        ...\Binaries\Win64\ue4ss\UE4SS.dll
        ...\Binaries\Win64\ue4ss\Mods\MatExpander\...
4. Start the game normally through Steam.

Already have UE4SS installed? Back up (or delete) your old dwmapi.dll and
ue4ss folder first, so you don't mix two versions.


How to use
----------
- From the main menu go to Create -> Create to enter the level editor.
- Open the material customize menu for a piece.
- In the finish dropdown pick a pack, e.g.  Pack: Skatepark.
- Every swatch is a material; the number on the tile is its index in the
  material list.

Keys / console
  F8          toggle the number overlays on the swatches
  F2          print picker diagnostics to the log
  matexpand   console command (press ~): re-runs the material injection,
              useful if the editor was open before the mod finished loading


Troubleshooting
---------------
- Log file:  ue4ss\UE4SS.log   (mod lines start with [MatExpander])
- The pack categories are added at runtime whenever the editor's material
  library is loaded. If they don't show up, press ~ and run:  matexpand
- Some materials may be skipped if the game does not ship their dependencies,
  and materials already in the game's default categories stay out of the packs.
- First launch takes a little longer than usual (UE4SS scans the game exe).


Uninstall
---------
Delete  dwmapi.dll  and the  ue4ss  folder from Ballest\Binaries\Win64.
Nothing else is touched - your game files are never modified.
