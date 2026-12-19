Ballest Material Expansion
==========================

UE4SS 4.0.0 (für Unreal Engine 5.8) und die MatExpander-Mod, bereits
installiert und aktiviert. UE4SS muss NICHT separat installiert werden -
es ist enthalten.

Was es macht
------------
Fügt die Material-Packs des eigenen Ballest Editors in die Finish-Auswahlliste
des Material-Pickers im Level-Editor des Spiels ein:

    Ball Skins, Environment: Instances, Stadium, Pack: Skatepark, ...

29 Kategorien, jede mit den Materialien ihres Packs (495 Materialien
insgesamt). Materialien, die es schon in den Kategorien des Spiels gibt
(Smooth, Rough, Glossy, Concrete, Tiled, Emissive, Special), werden in den
Packs nicht dupliziert. Jedes Swatch-Feld zeigt seine Materialnummer, und F8
blendet diese Nummern ein/aus.

Inhalt
------
  dwmapi.dll                       UE4SS-Loader (neben die Spiel-EXE)
  ue4ss\UE4SS.dll                  UE4SS 4.0.0
  ue4ss\UE4SS-settings.ini          Einstellungen (Standardwerte)
  ue4ss\Mods\MatExpander\          die Material-Erweiterungs-Mod
  ue4ss\Mods\mods.txt               Mod-Liste ("MatExpander : 1" = aktiviert)

Installation (neu - noch kein UE4SS)
------------------------------------
1. Spiel vollständig schließen.
2. Spielordner finden:
      Steam -> Rechtsklick auf "Ballest of Them All" -> Verwalten ->
      Lokale Dateien durchsuchen
   und öffnen:  Ballest\Binaries\Win64\
   (meist C:\Program Files (x86)\Steam\steamapps\common\
    Ballest of Them All\Ballest\Binaries\Win64\)
3. dwmapi.dll  und den Ordner  ue4ss  aus diesem Zip in diesen Win64-Ordner
   kopieren, sodass:
        ...\Binaries\Win64\dwmapi.dll
        ...\Binaries\Win64\ue4ss\UE4SS.dll
        ...\Binaries\Win64\ue4ss\Mods\MatExpander\...
4. Spiel normal über Steam starten.

Schon UE4SS installiert? Vorher die alte dwmapi.dll und den alten ue4ss-Ordner
sichern (oder löschen), damit sich keine Versionen vermischen.

Benutzung
---------
- Im Hauptmenü über Create -> Create in den Editor gehen.
- Das Material-Menü einer Spielfigur/eines Teils öffnen.
- In der Finish-Auswahlliste einen Pack wählen, z. B.  Pack: Skatepark.
- Jedes Feld ist ein Material; die Nummer darauf ist sein Listenindex.

Tasten / Konsole
  F8          Nummern auf den Feldern ein-/ausblenden
  F2          schreibt Picker-Diagnose ins Log
  matexpand   Konsolenbefehl (Taste ~): startet die Injektion erneut,
              nützlich wenn der Editor schon offen war, bevor die Mod lud

Fehlerbehebung
--------------
- Log:  ue4ss\UE4SS.log   (Mod-Zeilen beginnen mit [MatExpander])
- Die Custom-Kategorien werden zur Laufzeit hinzugefügt, sobald der Editor
  seine Material-Bibliothek lädt. Wenn sie fehlen: ~ drücken und  matexpand
  ausführen.
- Einige Materialien können übersprungen werden, wenn das Spiel ihre
  Abhängigkeiten nicht mitliefert.
- Der erste Start dauert etwas länger (UE4SS analysiert die Spiel-EXE).

Deinstallieren
--------------
dwmapi.dll  und den Ordner  ue4ss  aus Ballest\Binaries\Win64 löschen.
Sonst wird nichts angefasst - Spieldateien werden nie verändert.
