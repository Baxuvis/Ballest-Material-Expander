Ballest Material Expansion
==========================

UE4SS 4.0.0 (pour Unreal Engine 5.8) et le mod MatExpander, déjà installés et
activés. Vous n'avez PAS besoin d'installer UE4SS séparément : il est inclus.

Ce que ça fait
--------------
Ajoute les packs de matériaux du Ballest Editor personnalisé au menu déroulant
des finitions, dans le sélecteur de matériaux de l'éditeur de niveaux du jeu :

    Ball Skins, Environment: Instances, Stadium, Pack: Skatepark, ...

29 catégories, chacune contenant les matériaux de son pack (495 matériaux au
total). Les matériaux déjà présents dans les catégories du jeu (Smooth, Rough,
Glossy, Concrete, Tiled, Emissive, Special) ne sont pas dupliqués dans les
packs. Chaque vignette porte un numéro (son index de matériau), et F8 affiche
ou masque ces numéros.

Contenu
-------
  dwmapi.dll                       chargeur UE4SS (à côté de l'exe du jeu)
  ue4ss\UE4SS.dll                  UE4SS 4.0.0
  ue4ss\UE4SS-settings.ini          configuration (valeurs par défaut)
  ue4ss\Mods\MatExpander\          le mod d'extension des matériaux
  ue4ss\Mods\mods.txt               liste des mods ("MatExpander : 1" = activé)

Installation (nouvelle - pas encore d'UE4SS)
--------------------------------------------
1. Fermez complètement le jeu.
2. Trouvez le dossier du jeu :
      Steam -> clic droit sur "Ballest of Them All" -> Gérer ->
      Parcourir les fichiers locaux
   puis ouvrez :  Ballest\Binaries\Win64\
   (normalement C:\Program Files (x86)\Steam\steamapps\common\
    Ballest of Them All\Ballest\Binaries\Win64\)
3. Copiez  dwmapi.dll  et le dossier  ue4ss  de ce zip dans ce dossier Win64,
   pour obtenir :
        ...\Binaries\Win64\dwmapi.dll
        ...\Binaries\Win64\ue4ss\UE4SS.dll
        ...\Binaries\Win64\ue4ss\Mods\MatExpander\...
4. Lancez le jeu normalement via Steam.

Vous avez déjà UE4SS ? Sauvegardez (ou supprimez) votre ancien dwmapi.dll et
votre ancien dossier ue4ss avant de copier ceux-ci, pour ne pas mélanger deux
versions.

Utilisation
-----------
- Depuis le menu principal, allez dans Create -> Create pour entrer dans l'éditeur.
- Ouvrez le menu de personnalisation des matériaux d'une pièce.
- Dans le menu des finitions, choisissez un pack, par exemple  Pack: Skatepark.
- Chaque vignette est un matériau ; le numéro affiché est son index dans la liste.

Touches / console
  F8          afficher / masquer les numéros sur les vignettes
  F2          écrit des diagnostics du sélecteur dans le log
  matexpand   commande console (touche ~) : relance l'injection,
              utile si l'éditeur était déjà ouvert avant le chargement du mod

Dépannage
---------
- Log :  ue4ss\UE4SS.log   (les lignes du mod commencent par [MatExpander])
- Les catégories Custom sont ajoutées à l'exécution quand l'éditeur charge sa
  bibliothèque de matériaux. Si elles n'apparaissent pas, appuyez sur ~ et
  exécutez :  matexpand
- Certains matériaux peuvent être ignorés si le jeu ne fournit pas leurs
  dépendances.
- Le premier lancement est un peu plus long (UE4SS analyse l'exe du jeu).

Désinstallation
----------------
Supprimez  dwmapi.dll  et le dossier  ue4ss  dans Ballest\Binaries\Win64.
Rien d'autre n'est touché : les fichiers du jeu ne sont jamais modifiés.
