Ballest Material Expansion
==========================

UE4SS 4.0.0 (para Unreal Engine 5.8) e o mod MatExpander, já instalados e
ativados. Você NÃO precisa instalar o UE4SS separadamente - ele vem incluído.

O que faz
---------
Adiciona os packs de materiais do seu Ballest Editor personalizado ao menu de
acabamentos do seletor de materiais do editor de níveis do jogo:

    Ball Skins, Environment: Instances, Stadium, Pack: Skatepark, ...

29 categorias, cada uma com os materiais do seu pack (495 materiais no
total). Materiais que já existem nas categorias do próprio jogo (Smooth,
Rough, Glossy, Concrete, Tiled, Emissive, Special) não são duplicados nos
packs. Cada amostra leva um número (o índice do material), e F8 mostra/oculta
esses números.

Conteúdo
--------
  dwmapi.dll                       carregador do UE4SS (ao lado do exe do jogo)
  ue4ss\UE4SS.dll                  UE4SS 4.0.0
  ue4ss\UE4SS-settings.ini          configurações (padrão)
  ue4ss\Mods\MatExpander\          o mod de expansão de materiais
  ue4ss\Mods\mods.txt               lista de mods ("MatExpander : 1" = ativado)

Instalação (nova - você ainda não tem UE4SS)
--------------------------------------------
1. Feche o jogo completamente.
2. Encontre a pasta do jogo:
      Steam -> clique com o botão direito em "Ballest of Them All" ->
      Gerenciar -> Explorar arquivos locais
   e abra:  Ballest\Binaries\Win64\
   (normalmente C:\Program Files (x86)\Steam\steamapps\common\
    Ballest of Them All\Ballest\Binaries\Win64\)
3. Copie  dwmapi.dll  e a pasta  ue4ss  deste zip para essa pasta Win64,
   ficando assim:
        ...\Binaries\Win64\dwmapi.dll
        ...\Binaries\Win64\ue4ss\UE4SS.dll
        ...\Binaries\Win64\ue4ss\Mods\MatExpander\...
4. Inicie o jogo normalmente pela Steam.

Já tem UE4SS? Faça backup (ou apague) o dwmapi.dll e a pasta ue4ss antigos
antes de copiar estes, para não misturar versões.

Como usar
---------
- No menu principal, vá em Create -> Create para entrar no editor.
- Abra o menu de personalização de materiais de uma peça.
- No menu de acabamentos, escolha um pack, ex.:  Pack: Skatepark.
- Cada quadradinho é um material; o número nele é o índice na lista.

Teclas / console
  F8          mostra/oculta os números nas amostras
  F2          imprime diagnóstico do seletor no log
  matexpand   comando de console (tecla ~): refaz a injeção,
              útil se o editor já estava aberto antes do mod carregar

Solução de problemas
--------------------
- Log:  ue4ss\UE4SS.log   (linhas do mod começam com [MatExpander])
- As categorias Custom são adicionadas em tempo de execução quando o editor
  carrega a biblioteca de materiais. Se não aparecerem, aperte ~ e rode:
  matexpand
- Alguns materiais podem ser pulados se o jogo não trouxer as dependências.
- O primeiro início demora um pouco mais (o UE4SS analisa o exe do jogo).

Desinstalar
-----------
Apague  dwmapi.dll  e a pasta  ue4ss  em Ballest\Binaries\Win64.
Nada mais é tocado - os arquivos do jogo nunca são modificados.
