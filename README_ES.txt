Ballest Material Expansion
==========================

UE4SS 4.0.0 (para Unreal Engine 5.8) y el mod MatExpander, ya instalados y
activados. NO necesitas instalar UE4SS por separado: viene incluido.

Qué hace
--------
Añade los packs de materiales del Ballest Editor personalizado al desplegable
de acabados del selector de materiales del editor de niveles del juego:

    Ball Skins, Environment: Instances, Stadium, Pack: Skatepark, ...

29 categorías, cada una con los materiales de su pack (495 materiales en
total). Los materiales que ya existen en las categorías propias del juego
(Smooth, Rough, Glossy, Concrete, Tiled, Emissive, Special) no se duplican en
los packs. Cada muestra (swatch) lleva un número con su índice de material, y
F8 muestra u oculta esos números.

Contenido
---------
  dwmapi.dll                       cargador de UE4SS (va junto al exe del juego)
  ue4ss\UE4SS.dll                  UE4SS 4.0.0
  ue4ss\UE4SS-settings.ini          configuración (valores por defecto)
  ue4ss\Mods\MatExpander\          el mod de expansión de materiales
  ue4ss\Mods\mods.txt               lista de mods ("MatExpander : 1" = activado)

Instalación (nueva - todavía NO tienes UE4SS)
--------------------------------------------
1. Cierra el juego por completo.
2. Localiza la carpeta del juego:
      Steam -> clic derecho en "Ballest of Them All" -> Administrar ->
      Explorar archivos locales
   y abre:  Ballest\Binaries\Win64\
   (normalmente C:\Program Files (x86)\Steam\steamapps\common\
    Ballest of Them All\Ballest\Binaries\Win64\)
3. Copia  dwmapi.dll  y la carpeta  ue4ss  de este zip en esa carpeta Win64,
   de forma que quede:
        ...\Binaries\Win64\dwmapi.dll
        ...\Binaries\Win64\ue4ss\UE4SS.dll
        ...\Binaries\Win64\ue4ss\Mods\MatExpander\...
4. Inicia el juego normalmente desde Steam.

¿Ya tienes UE4SS? Haz copia de seguridad (o borra) tu dwmapi.dll y tu carpeta
ue4ss antiguas antes de copiar estas, para no mezclar versiones.

Cómo usarlo
-----------
- Desde el menú principal ve a Create -> Create para entrar al editor.
- Abre el menú de personalización de materiales de una pieza.
- En el desplegable de acabados elige un pack, por ejemplo  Pack: Skatepark.
- Cada muestra es un material; el número de la casilla es su índice en la lista.

Teclas / consola
  F8          mostrar/ocultar los números de las muestras
  F2          imprime diagnóstico del selector en el log
  matexpand   comando de consola (tecla ~): vuelve a ejecutar la inyección,
              útil si el editor ya estaba abierto antes de que cargara el mod

Solución de problemas
---------------------
- Log:  ue4ss\UE4SS.log   (las líneas del mod empiezan por [MatExpander])
- Las categorías Custom se añaden en tiempo de ejecución cuando el editor
  carga su biblioteca de materiales. Si no aparecen, pulsa ~ y ejecuta:
  matexpand
- Algunos materiales pueden omitirse si el juego no incluye sus dependencias.
- El primer arranque tarda algo más (UE4SS analiza el exe del juego).

Desinstalar
-----------
Borra  dwmapi.dll  y la carpeta  ue4ss  de Ballest\Binaries\Win64.
No se toca nada más: los archivos del juego nunca se modifican.
