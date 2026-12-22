# Névoa Alpina · Sistema de design

**Névoa alpina · proposta para revisão humana**

[Components no Penpot](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=1363cda7-1338-804d-8009-20c558d78585) · [Protótipos de origem](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=f432ccc7-88a4-805f-8009-208ee8f7fdcf) · [Mapa portátil](DESIGN.md) · [Handoff para Flutter](FLUTTER-HANDOFF.md)

O menu mostra se é possível iniciar a captura. Preferências concentra a edição. A legenda
permanece sobre o conteúdo, fora da janela de configuração. Essa divisão orienta o destaque
das ações, a leitura dos estados e o uso da transparência.

Para localizar uma decisão, use **01** para a visão geral, **02–07** para fundamentos,
**08–09** para controles e estados, **10** para composições e **11** para interação e
acessibilidade. Os nomes em código correspondem à biblioteca local ou aos papéis indicados
nas tabelas. As medidas estão em px de desenho. Larguras de exemplo podem crescer com o texto.

## Fronteira da biblioteca

A [feature 009](specs/009-design-system/spec.md) usa este catálogo como referência visual.
A biblioteca interna de Flutter reúne os fundamentos de interface, o tema claro, as oito
famílias de controles e indicadores e os seis padrões de composição com conteúdo e ações
fornecidos pelo consumidor.

| Referência | Definição compartilhável | Responsabilidade do aplicativo |
| --- | --- | --- |
| Cores, tipografia e elevação | Papéis de interface, estilos de texto, superfícies, formas e efeitos de apresentação. | Papéis `color.brand.*`, `color.menu.*`, `color.caption.*` e `opacity.caption`, estilos `Menu` e `Subtitle`, materiais e dimensões de janelas nativas. As primitivas compartilhadas continuam disponíveis para papéis genéricos. |
| ConnectionStatus, ConnectionGroup e AuthAlert | Indicador neutro, de andamento, sucesso ou erro, grupo de controles e diálogo acessível com mensagem, ação e foco informados. | Estados de conexão, caminhos e arquivos de credencial, autenticação, sanitização do motivo, frequência de abertura e destino contextual do foco. |
| CaptionPalette, CaptionAdjustment e CaptionPreview | Grupo de amostras ordenadas, ajuste com faixa e unidade informadas e superfície passiva com opacidade de fundo independente. | Paleta de dez cores, elegibilidade de **Sem cor**, padrões de leitura, cálculo de tamanho na base 18, limites por linha, intervalos, escolha do texto e comportamento da janela de legendas. |
| ActionBar e navegação | Alinhamento de ações, feedback, ordenação do foco e indicação de seleção. | Rótulos como **Aplicar**, condições para gravar e restaurar, armazenamento do rascunho e troca de seções. |
| MenuLegenda e Marca | Fundamentos de interface aplicáveis a novas composições quando houver uso. | Os seis estados do menu de captura, as máscaras e os ícones de Dock e Finder permanecem referências do produto. |

As definições de foco, teclado, contraste e aparência dos controles se aplicam à biblioteca.
As respostas da revisão humana orientam sua adoção. As medidas, nomes e amostras de produto
continuam registrados para rastrear o desenho original.

## Auditoria e critérios de consolidação

A auditoria cruzou os [princípios do projeto](design-principles.md) com os documentos de
[menu e identidade](specs/001-macos-menu-bar/design.md), [Legendas](specs/003-subtitle-preferences/design.md)
e [Transcrição](specs/005-transcription-settings/design.md). A página original reúne dez quadros
e já tinha seis componentes de menu e onze de marca. A biblioteca local começou sem tokens,
cores e tipografias cadastrados. A cópia da página ficou fora da contagem de ocorrências.

| Evidência observada | Decisão nesta extração |
| --- | --- |
| O preenchimento `#192331` aparece 146 vezes e `#515D70` aparece 52. Há vários cinzas de apoio. | Concentrar leitura em dois papéis. Separar ícone, divisor e limite funcional, inclusive quando dois papéis têm o mesmo RGB. |
| As camadas de texto usam Inter, entrelinha 1,25 e vários pesos para o mesmo corpo. | Manter Inter no arquivo. Usar alturas específicas por função e reduzir as variações de peso. Para ajuda corrente, adotar 13/18. Reservar 12/15 para notas breves. |
| Botões medem 34 ou 36. Linhas variam em torno de 48–50. | Usar 36 para ação, 34 para campo e 48 como referência de linha simples. Permitir crescimento com ajuda e ampliação. |
| Navegação com raio 13, grupo 15 e folha 22. | Consolidar em 12, 16 e 20. Conservar 28 na moldura. Círculos seguem o diâmetro. |
| Sombras pequenas variam em deslocamento, desfoque e opacidade. | Unificar controles em uma sombra curta. Reservar níveis próprios para janela, menu e folha. |
| A marca do menu é monocromática e o ícone de aplicativo usa um gradiente. | Reutilizar as duas aplicações originais. As cores do ícone permanecem independentes do azul de ação. |
| As aparências do menu e os estados da conexão aparecem combinados em quadros estáticos. | Documentar aparência e estado separadamente. O tema do sistema não determina a disponibilidade da captura. |
| Falhas recuperáveis e credenciais ilegíveis usam o mesmo painel. | Manter uma estrutura de erro e variar o motivo, a orientação, o destino do foco e a disponibilidade da nova tentativa. |

O azul intermediário de hover e o âmbar de aviso são propostas para papéis solicitados sem
amostra inequívoca nos quadros. Também são propostas as combinações de interação que os
quadros estáticos não exibiam. A revisão deve confirmar esses valores, as medidas arredondadas
e a distinção entre seleção e foco antes de qualquer adoção.

## Catálogo de tokens

Use o nome semântico para escolher um papel. Por exemplo, o foco aponta para a mesma primitiva
da ação principal e pode evoluir de forma independente. Chaves indicam um alias lido do
catálogo. Uma sombra guarda a composição completa. Opacidade atua na camada de fundo, mantendo
texto e ícones opacos. A tabela de estilos descreve a tipografia nativa do Penpot.

### Primitivas

| Tipo | Primitiva | Valor |
| --- | --- | --- |
| borderWidth | `border.1` | `1` |
| borderWidth | `border.2` | `2` |
| color | `color.amber.800` | `#805500` |
| color | `color.black` | `#000000` |
| color | `color.blue.50` | `#E7EFFC` |
| color | `color.blue.100` | `#E1E9F7` |
| color | `color.blue.400` | `#3476CA` |
| color | `color.blue.500` | `#075FD0` |
| color | `color.blue.600` | `#0E56BA` |
| color | `color.blue.700` | `#124EAA` |
| color | `color.blue.800` | `#183CBC` |
| color | `color.blue.900` | `#0B1C3A` |
| color | `color.brown.500` | `#926744` |
| color | `color.gray.500` | `#777981` |
| color | `color.green.50` | `#E6F4EC` |
| color | `color.green.300` | `#50D886` |
| color | `color.green.500` | `#468650` |
| color | `color.green.700` | `#146437` |
| color | `color.orange.500` | `#EE8541` |
| color | `color.purple.500` | `#835DB2` |
| color | `color.red.50` | `#FCE9E9` |
| color | `color.red.500` | `#DC4649` |
| color | `color.red.700` | `#9C252D` |
| color | `color.sky.300` | `#72D9FF` |
| color | `color.slate.25` | `#FBFCFE` |
| color | `color.slate.50` | `#F6F8FC` |
| color | `color.slate.100` | `#E9EDF3` |
| color | `color.slate.200` | `#D6DBE4` |
| color | `color.slate.500` | `#687385` |
| color | `color.slate.600` | `#515D70` |
| color | `color.slate.900` | `#192331` |
| color | `color.slate.950` | `#1E222C` |
| color | `color.white` | `#FFFFFF` |
| color | `color.yellow.500` | `#FFE234` |
| borderRadius | `radius.8` | `8` |
| borderRadius | `radius.12` | `12` |
| borderRadius | `radius.16` | `16` |
| borderRadius | `radius.20` | `20` |
| borderRadius | `radius.28` | `28` |
| borderRadius | `radius.9999` | `9999` |
| sizing | `size.16` | `16` |
| sizing | `size.20` | `20` |
| sizing | `size.22` | `22` |
| sizing | `size.24` | `24` |
| sizing | `size.32` | `32` |
| sizing | `size.34` | `34` |
| sizing | `size.36` | `36` |
| sizing | `size.42` | `42` |
| sizing | `size.48` | `48` |
| spacing | `spacing.4` | `4` |
| spacing | `spacing.8` | `8` |
| spacing | `spacing.12` | `12` |
| spacing | `spacing.16` | `16` |
| spacing | `spacing.24` | `24` |
| spacing | `spacing.32` | `32` |

### Cores da interface clara

| Token | Origem | Resolvido | Aplicação |
| --- | --- | --- | --- |
| `color.surface.panel` | `{color.slate.50}` | `#F6F8FC` | Painel de leitura |
| `color.surface.group` | `{color.white}` | `#FFFFFF` | Grupo de linhas |
| `color.surface.field` | `{color.slate.25}` | `#FBFCFE` | Área de entrada |
| `color.surface.disabled` | `{color.slate.100}` | `#E9EDF3` | Ação temporariamente indisponível |
| `color.surface.hover` | `{color.blue.50}` | `#E7EFFC` | Realce leve sob o ponteiro |
| `color.surface.pressed` | `{color.blue.100}` | `#E1E9F7` | Superfície pressionada ou selecionada |
| `color.text.primary` | `{color.slate.900}` | `#192331` | Rótulos e valores de consulta |
| `color.text.secondary` | `{color.slate.600}` | `#515D70` | Ajuda e contexto |
| `color.text.inverse` | `{color.white}` | `#FFFFFF` | Texto sobre ação azul |
| `color.icon.default` | `{color.slate.600}` | `#515D70` | Símbolo funcional sem destaque |
| `color.border.divider` | `{color.slate.200}` | `#D6DBE4` | Separação decorativa entre linhas |
| `color.border.control` | `{color.slate.500}` | `#687385` | Limite do controle interativo |
| `color.action.primary` | `{color.blue.500}` | `#075FD0` | Ação de maior destaque |
| `color.action.hover` | `{color.blue.600}` | `#0E56BA` | Ação sob o ponteiro |
| `color.action.pressed` | `{color.blue.700}` | `#124EAA` | Ação durante a pressão |
| `color.focus.ring` | `{color.blue.500}` | `#075FD0` | Foco externo |
| `color.selection.text` | `{color.blue.700}` | `#124EAA` | Texto da opção ativa |
| `color.feedback.success` | `{color.green.700}` | `#146437` | Confirmação ou conexão estabelecida |
| `color.feedback.warning` | `{color.amber.800}` | `#805500` | Aviso que pede atenção |
| `color.feedback.error` | `{color.red.700}` | `#9C252D` | Motivo de falha ou valor inválido |
| `color.feedback.info` | `{color.blue.700}` | `#124EAA` | Orientação e andamento |
| `color.feedback.success-bg` | `{color.green.50}` | `#E6F4EC` | Base para sucesso |
| `color.feedback.error-bg` | `{color.red.50}` | `#FCE9E9` | Base para erro |

### Identidade e materiais

| Token | Origem | Resolvido | Aplicação |
| --- | --- | --- | --- |
| `color.menu.dark` | `{color.slate.950}` | `#1E222C` | Meio do gradiente escuro do menu |
| `color.menu.online-dark` | `{color.green.300}` | `#50D886` | Marcador Online no menu escuro |
| `color.brand.start` | `{color.sky.300}` | `#72D9FF` | Início do azul do ícone do app |
| `color.brand.end` | `{color.blue.800}` | `#183CBC` | Fim do azul do ícone do app |
| `color.surface.backdrop` | `{color.blue.900}` | `#0B1C3A` | Base de profundidade e sombra |

| Token | Origem | Resolvido | Aplicação |
| --- | --- | --- | --- |
| `opacity.panel` | `97%` | 0,97 | Fundo do painel |
| `opacity.group` | `81%` | 0,81 | Fundo dos grupos |
| `opacity.caption` | `60%` | 0,6 | Fundo da legenda de demonstração |

O fundo de 60% exemplifica a prévia em Legendas. A pessoa pode escolher de 0 a 100%.
Compor o grupo branco sobre o painel, já composto sobre o desktop. Não transferir a
translucidez para o conteúdo. As cores cadastradas em `Subtitle` correspondem aos nomes
sem o prefixo `color.`. O catálogo de tokens mantém as referências às primitivas.

### Paleta da legenda

Os dez matizes seguem a [paleta existente](lib/features/subtitle_preferences/presentation/subtitle_palette.dart).
A marca recomendada maximiza a razão de contraste entre preto e branco em cada disco. O valor
na última coluna mede apenas marca sobre disco. A leitura da legenda sobre vídeo depende da
composição completa.

| Cor | Token | Primitiva | RGB | Marca | Contraste |
| --- | --- | --- | --- | --- | --- |
| Branco | `color.caption.white` | `{color.white}` | `#FFFFFF` | Preta | 21,00∶1 |
| Preto | `color.caption.black` | `{color.black}` | `#000000` | Branca | 21,00∶1 |
| Cinza | `color.caption.gray` | `{color.gray.500}` | `#777981` | Preta | 4,84∶1 |
| Vermelho | `color.caption.red` | `{color.red.500}` | `#DC4649` | Preta | 5,02∶1 |
| Laranja | `color.caption.orange` | `{color.orange.500}` | `#EE8541` | Preta | 8,07∶1 |
| Amarelo | `color.caption.yellow` | `{color.yellow.500}` | `#FFE234` | Preta | 16,18∶1 |
| Verde | `color.caption.green` | `{color.green.500}` | `#468650` | Preta | 4,79∶1 |
| Azul | `color.caption.blue` | `{color.blue.400}` | `#3476CA` | Preta | 4,59∶1 |
| Roxo | `color.caption.purple` | `{color.purple.500}` | `#835DB2` | Branca | 5,03∶1 |
| Marrom | `color.caption.brown` | `{color.brown.500}` | `#926744` | Branca | 4,95∶1 |

No Subtitle Generator, o aplicativo fornece a ordem de Texto, Contorno e Fundo e define
quais grupos recebem **Sem cor**. Uma escolha explícita de ausência de cor é distinta de
uma cor com opacidade zero. Na biblioteca, o contorno de seleção, a marca e o nome identificam
o valor fornecido, com um indicador externo separado para o foco.

### Tipografia

| Estilo em Subtitle | Corpo / linha (px) | Peso | Entreletra | Uso |
| --- | --- | --- | --- | --- |
| `Subtitle` | 36 / 42 | 600 | 0 px | Legenda de demonstração a 200% |
| `Display` | 32 / 40 | 700 | 0 px | Abertura da documentação |
| `Title` | 21 / 26 | 700 | 0 px | Título do painel |
| `Menu` | 17 / 21 | 500 | 0 px | Comando no menu |
| `Heading` | 16 / 20 | 600 | 0 px | Título do grupo |
| `Label` | 15 / 20 | 500 | 0 px | Rótulo persistente |
| `Action` | 14 / 20 | 600 | 0 px | Comando de botão |
| `Body` | 14 / 20 | 400 | 0 px | Valor ou texto de consulta |
| `Status` | 13 / 18 | 600 | 0 px | Nome do estado |
| `Help` | 13 / 18 | 400 | 0 px | Explicação, unidade ou recuperação |
| `Caption` | 12 / 15 | 400 | 0 px | Legenda auxiliar curta |

Família **Inter** no Penpot. Para o macOS, a referência visual é a fonte do sistema **SF Pro**.
A biblioteca permite trocar a família e preserva as relações de corpo, entrelinha e peso
dos estilos de interface. A tabela converte o multiplicador do Penpot em altura de linha
arredondada ao px. No aplicativo, o corpo demonstrativo da legenda deriva da base 18 multiplicada
pela escala. O estilo Display identifica o catálogo. O título da janela permanece em Title.

### Espaço, tamanho e forma

| Token | Origem | Resolvido | Aplicação |
| --- | --- | --- | --- |
| `spacing.micro` | `{spacing.4}` | `4` | Entre valor e detalhe próximo |
| `spacing.compact` | `{spacing.8}` | `8` | Ícone e rótulo, grupos de ações |
| `spacing.control` | `{spacing.12}` | `12` | Recuo interno do controle |
| `spacing.group` | `{spacing.16}` | `16` | Recuo nas linhas agrupadas |
| `spacing.section` | `{spacing.24}` | `24` | Separação de blocos |
| `spacing.panel` | `{spacing.32}` | `32` | Margem do painel amplo |
| `radius.field` | `{radius.8}` | `8` | Campos, caixas de valor e seletores |
| `radius.navigation` | `{radius.12}` | `12` | Realce da seção |
| `radius.group` | `{radius.16}` | `16` | Grupo de preferências |
| `radius.dialog` | `{radius.20}` | `20` | Folha de alerta |
| `radius.window` | `{radius.28}` | `28` | Moldura da janela |
| `radius.round` | `{radius.9999}` | `9999` | Extremidades semicirculares, limitadas pela menor dimensão |
| `size.glyph` | `{size.16}` | `16` | Glifo de abertura, indicador do interruptor |
| `size.switch` | `{size.20}` | `20` | Altura do interruptor |
| `size.swatch` | `{size.22}` | `22` | Disco de cor |
| `size.icon` | `{size.24}` | `24` | Área do símbolo na lateral |
| `size.target` | `{size.32}` | `32` | Área acionável da amostra |
| `size.field` | `{size.34}` | `34` | Altura do campo e do seletor |
| `size.action` | `{size.36}` | `36` | Altura do botão |
| `size.navigation` | `{size.42}` | `42` | Altura do item de navegação |
| `size.row` | `{size.48}` | `48` | Linha simples de referência |
| `border.hairline` | `{border.1}` | `1` | Borda e separador |
| `border.focus` | `{border.2}` | `2` | Anel de foco |

A escala de espaçamento parte de 4. Tamanhos ópticos e espessuras pertencem a escalas próprias.
A janela de 984 × 688 ocupa o desktop de referência de 1440 × 900. A lateral mede 220.
A área principal distribui rótulo, controle e valor em colunas. Os grupos medidos têm 698 de
largura, com linhas internas de 666. O rodapé mantém a confirmação à direita. A seção ativa
continua visível durante a edição. Em área compacta, priorizar rótulo acima do controle e
rolagem vertical. O [roteiro de revisão](FLUTTER-HANDOFF.md) detalha o cenário de 480 × 320.

### Elevação

| Token | X / Y | Desfoque | Expansão | Cor RGBA | Aplicação |
| --- | --- | --- | --- | --- | --- |
| `elevation.control` | 0 / 2 | 4 | 0 | `#0B1C3A29` | Botão e controle elevado |
| `elevation.dialog` | 0 / 9 | 24 | 0 | `#19233147` | Folha sobre a janela |
| `elevation.window` | 0 / 20 | 44 | 0 | `#0B1C3A52` | Janela acima do desktop |
| `elevation.menu` | 0 / 10 | 24 | 0 | `#0B1C3A52` | Menu flutuante |

Os quatro efeitos são sombras externas. A notação de cor termina com o canal alfa em hexadecimal.
Linhas internas usam divisores. Um grupo se distingue pela superfície clara e pela borda fina.
A documentação original cita desfoque de 26 na janela. No Penpot a simulação usa preenchimentos
translúcidos. Validar separadamente o material disponível no macOS.

### Iconografia

- Na lateral da página original, o símbolo de 18 ocupa uma base de 24. A abertura de lista
  usa glifo de 16. O interruptor de 36 × 20 contém um indicador de 16. Símbolos decorativos
  junto de texto dispensam anúncio separado.
- A máscara da barra aparece em 100, 24 e 18. Claro e Escuro identificam o fundo de destino. O balão contém
  cinco hastes e dois segmentos de texto. Até 18, são três hastes e um traço. Preservar
  espaços internos ao inspecionar em 1× e 2×.
- Dock e Finder usam 144, 80, 48, 32 e 16, com base azul e reflexo superior. Os exemplos
  medidos têm raio proporcional a 23,5% da dimensão. Não aplicar esse raio aos controles.

### Temas e contraste

`modes/light` define a aparência canônica de Preferências. As cores de legenda ficam
independentes do modo. A referência escura existente é localizada no menu. O gradiente dos
menus originais usa três paradas em 0%, 50% e 100%, todas a 95% de opacidade.

| Parte do menu original | Claro | Escuro |
| --- | --- | --- |
| Fundo | `#FFFFFF → #EEF3FB → #E1EAF7` | `#292D39 → #1E222C → #313442` |
| Texto de estado | `#3F4A5D` | `#ECF0F7` |
| Comando disponível | `#192331` | `#FFFFFF` |
| Marcador Online | `#168340` | `#50D886` |
| Divisor | `#192331` a 20% | Branco a 20% |
| Borda interna | Branco a 80%, 1 px | Branco a 35%, 1 px |

A tabela abaixo mede luminância relativa sRGB sobre cores sólidas. Os nomes omitem `color.`.
Os valores seguem os alvos dos [princípios do projeto](design-principles.md).

| Primeiro plano | Fundo | Razão | Referência |
| --- | --- | --- | --- |
| `text.primary` | `surface.panel` | 14,89∶1 | Texto ≥ 4,5 |
| `text.secondary` | `surface.panel` | 6,27∶1 | Texto ≥ 4,5 |
| `text.secondary` | `surface.disabled` | 5,67∶1 | Texto ≥ 4,5 |
| `text.inverse` | `action.primary` | 5,90∶1 | Texto ≥ 4,5 |
| `text.inverse` | `action.hover` | 6,87∶1 | Texto ≥ 4,5 |
| `text.inverse` | `action.pressed` | 7,79∶1 | Texto ≥ 4,5 |
| `feedback.error` | `feedback.error-bg` | 6,62∶1 | Texto ≥ 4,5 |
| `feedback.success` | `feedback.success-bg` | 6,37∶1 | Texto ≥ 4,5 |
| `feedback.warning` | `surface.group` | 6,53∶1 | Texto ≥ 4,5 |
| `feedback.info` | `surface.hover` | 6,73∶1 | Texto ≥ 4,5 |
| `selection.text` | `surface.pressed` | 6,38∶1 | Texto ≥ 4,5 |
| `menu.online-dark` | `menu.dark` | 8,72∶1 | Sinal ≥ 3 |
| `border.control` | `surface.field` | 4,67∶1 | Sinal ≥ 3 |
| `focus.ring` | `surface.panel` | 5,55∶1 | Sinal ≥ 3 |
| `border.divider` | `surface.group` | 1,39∶1 | Somente decorativo |

O divisor exige outro sinal quando o limite identifica um controle. A tabela mede pares
da interface. A pessoa escolhe as cores, o contorno e a opacidade da legenda sobre vídeo
nas preferências do aplicativo. O dourado `#CA8B0C` é referência para a revisão do aviso.
Seu uso funcional deve atender ao contraste do papel sobre o fundo em que aparecer.

## Componentes e estados de interação

As dimensões abaixo são amostras dos componentes principais. A largura final depende do texto,
das opções e do espaço disponível. O [mapa de estilos](DESIGN.md#components) relaciona as
combinações aos seus valores. O [handoff](FLUTTER-HANDOFF.md#contratos-de-apresentação)
detalha os dados e as ações esperadas.

| Estado | Regra de apresentação |
| --- | --- |
| Default | Mostrar a função e o valor atual sem exigir interação. |
| Hover | Realçar a área acionável sem mover o rótulo. Conservar as informações no repouso. |
| Pressed | Usar o tom de pressão enquanto durar o gesto. Retirar a sombra nos botões. |
| Focus | Usar linha de 2 px. Em botões, a tinta escura separa o foco do azul. Em campos, usar o anel azul. Manter o foco perceptível junto da seleção ou do erro. |
| Selected | Manter a escolha visível quando o foco sair. Nas cores, combinar marca e nome. |
| Disabled | Bloquear ativação, preservar a informação e explicar a dependência próxima ao controle. |
| ReadOnly | Mostrar o conteúdo confirmado como texto legível. Remover a aparência de edição. |
| Empty | Manter o rótulo e oferecer uma orientação curta. O campo vazio só é inválido quando a regra da entrada exigir valor. |
| Loading | Comunicar o que está em curso sem deslocar a ação. Evitar solicitações concorrentes. |
| Error | Expor motivo e recuperação próximos à origem. Preservar o rascunho. |

A tabela descreve o comportamento esperado. As combinações efetivamente desenhadas em cada
família aparecem a seguir. Foco em uma opção selecionada, por exemplo, combina sinais
independentes. Um quadro estático não valida os eventos de teclado.

### Button

Executar uma ação com hierarquia primária ou secundária. Rótulo e sinal de andamento quando aplicável.

- **Amostra** de 152 × 36 px, organização horizontal.
- **Variantes** — `Hierarchy=Primary` com `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`, `Loading`. `Hierarchy=Secondary` com `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`.
- **Cores e efeitos observados** — `color.action.primary`, `elevation.control`, `color.text.inverse`, `color.action.hover`, `color.action.pressed`, `color.surface.backdrop`, `color.surface.disabled`, `color.text.secondary`, `color.surface.group`, `color.border.control`, `color.text.primary`, `color.surface.hover`, `color.surface.pressed`.
- **Layout e acesso** — Crescer com o verbo. Impedir duplo acionamento. Anunciar progresso e resultado.

### TextField

Editar um caminho ou o limite em minutos. Área de entrada e valor. A linha fornece rótulo, unidade e mensagem.

- **Amostra** de 176 × 34 px, organização horizontal.
- **Variantes** — `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`, `Empty`, `Error`, `ReadOnly`.
- **Cores e efeitos observados** — `color.surface.field`, `color.border.control`, `color.text.primary`, `color.surface.hover`, `color.action.primary`, `color.surface.pressed`, `color.focus.ring`, `color.surface.disabled`, `color.text.secondary`, `color.feedback.error`.
- **Layout e acesso** — Expandir com o espaço disponível. Vincular erro e instrução ao campo. Conservar o valor em consulta.

### Select

Escolher idioma ou saída de áudio. Valor atual e indicador de abertura.

- **Amostra** de 188 × 34 px, organização horizontal.
- **Variantes** — `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`, `ReadOnly`.
- **Cores e efeitos observados** — `color.surface.field`, `color.border.control`, `color.text.primary`, `color.icon.default`, `color.surface.hover`, `color.action.primary`, `color.surface.pressed`, `color.focus.ring`, `color.surface.disabled`, `color.text.secondary`.
- **Layout e acesso** — Expandir o texto antes de ocultar detalhes. Permitir setas e Escape. Anunciar seleção e disponibilidade.

### Switch

Ativar detecção automática ou autenticação inicial. Trilho e indicador móvel. A posição do indicador comunica o valor mesmo sem cor.

- **Amostra** de 36 × 20 px, organização horizontal.
- **Variantes** — `Value=Off` com `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`. `Value=On` com `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`.
- **Cores e efeitos observados** — `color.border.control`, `color.surface.group`, `color.text.secondary`, `color.text.primary`, `color.focus.ring`, `color.surface.disabled`, `color.action.primary`, `color.action.hover`, `color.action.pressed`, `color.surface.backdrop`.
- **Layout e acesso** — Manter o indicador circular. Permitir Espaço e comunicar o estado junto do rótulo.

### NavigationItem

Selecionar um painel de Preferências. Símbolo, nome da seção e área de realce.

- **Amostra** de 192 × 42 px, organização horizontal.
- **Variantes** — `Value=Idle` com `State` em `Default`, `Hover`, `Pressed`, `Focus`. `Value=Selected` com `State` em `Default`, `Hover`, `Pressed`, `Focus`.
- **Cores e efeitos observados** — `color.text.primary`, `color.action.primary`, `color.text.inverse`, `color.surface.hover`, `color.surface.pressed`, `color.focus.ring`, `color.surface.group`, `elevation.control`, `color.selection.text`.
- **Layout e acesso** — Ocupar a largura útil da lateral. Indicar seleção e foco separadamente.

### Swatch

Representar uma opção de cor. Alvo de 32, disco de 22 e marca no estado selecionado. Amostra amarela no quadro de variantes.

- **Amostra** de 32 × 32 px, organização horizontal.
- **Variantes** — `Value=Idle` com `State` em `Default`, `Hover`, `Pressed`, `Focus`. `Value=Selected` com `State` em `Default`, `Hover`, `Pressed`, `Focus`.
- **Cores e efeitos observados** — `color.caption.yellow`, `color.surface.hover`, `color.surface.pressed`, `color.text.primary`, `color.action.primary`, `color.caption.black`.
- **Layout e acesso** — Conservar o alvo ao quebrar a linha. Expor nome, grupo e seleção. Representar Sem cor por símbolo próprio na paleta que admite ausência.

### Slider

Ajustar um valor dentro de uma faixa. Trilho, progresso e indicador.

- **Amostra** de 196 × 32 px, organização horizontal.
- **Variantes** — `State` em `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`.
- **Cores e efeitos observados** — `color.action.primary`, `color.surface.group`, `color.border.divider`, `color.action.hover`, `color.surface.hover`, `color.action.pressed`, `color.surface.pressed`, `color.border.control`, `color.surface.disabled`.
- **Layout e acesso** — Estender o trilho. Aceitar clique, arraste e setas com anúncio do valor. A amostra usa a cor do divisor na parte inativa do trilho. Quando esse traço identifica o percurso, aplicar um sinal funcional que atenda a 3∶1 na superfície de referência e mantenha o percurso visível em Aumentar Contraste.

### ConnectionStatus

Apresentar texto e sinal passivo para os estados neutro, de andamento, de sucesso e de erro.
Offline, Authenticating, Online e Error são os nomes usados na amostra de conexão.

- **Amostra** de 100 × 26, 152 × 26 px, organização horizontal.
- **Variantes** — `State` em `Offline`, `Authenticating`, `Online`, `Error`.
- **Cores e efeitos observados** — `color.surface.disabled`, `color.text.secondary`, `color.surface.hover`, `color.feedback.info`, `color.feedback.success-bg`, `color.feedback.success`, `color.feedback.error-bg`, `color.feedback.error`.
- **Layout e acesso** — Ajustar ao texto. É informação passiva. Anunciar apenas transições relevantes.

## Composições de Preferências

O quadro 10 mostra como combinar controles em linhas, grupos e ações. As fichas preservam
os exemplos de Preferências. A entrega reutilizável corresponde à estrutura de apresentação
descrita na [fronteira da biblioteca](#fronteira-da-biblioteca). Os exemplos de 696 px partem
da largura útil de um grupo na janela ampla, arredondada para a grade. Ajustar as medidas ao conteúdo.

### CaptionPalette

Escolher cor de texto, contorno ou fundo. Rótulo, opções em ordem estável e valor por extenso.

- **Amostra** de 696 × 80 px, organização horizontal.
- **Elementos internos** — `Swatch`.
- **Cores e efeitos observados** — `color.surface.group`, `color.text.primary`, `color.caption.black`, `color.caption.white`, `color.caption.gray`, `color.caption.red`, `color.caption.orange`, `color.caption.yellow`, `color.caption.green`, `color.caption.blue`, `color.caption.purple`, `color.caption.brown`.
- **Layout e acesso** — Quebrar o conjunto mantendo uma parada de Tab. Exibir ausência de cor quando a lista recebida incluir essa opção.

### CaptionAdjustment

Mostrar um ajuste de leitura e seu valor. Rótulo, controle de faixa e número com unidade.

- **Amostra** de 696 × 72 px, organização horizontal.
- **Elementos internos** — `Slider`.
- **Cores e efeitos observados** — `color.surface.group`, `color.text.primary`, `color.action.primary`, `color.border.divider`, `color.surface.disabled`.
- **Layout e acesso** — Empilhar ao faltar espaço. Comunicar a condição de bloqueio e preservar o valor anterior.

### ActionBar

Separar restauração, pendência e confirmação. Restaurar, indicador de pendência e Confirmar. Ocultar a restauração nos contextos em que não se aplica.

- **Amostra** de 696 × 64 px, organização horizontal.
- **Elementos internos** — `Button`.
- **Cores e efeitos observados** — `color.text.primary`, `color.text.secondary`, `color.surface.group`, `color.action.primary`.
- **Layout e acesso** — Alinhar a confirmação à direita. Permitir quebra mantendo a ordem de foco e acesso ao final da rolagem.

### ConnectionGroup

Exibir conexão e permitir ação imediata. Estado, comando, arquivo com seletor e opção de autenticação na inicialização. A linha de conexão troca o texto e o comando conforme o estado.

- **Amostra** de 696 × 172 px, organização vertical.
- **Elementos internos** — `ConnectionStatus`, `Button`, `TextField`, `Switch`.
- **Cores e efeitos observados** — `color.surface.group`, `color.border.divider`, `color.text.secondary`, `color.surface.disabled`, `color.surface.field`, `color.border.control`.
- **Layout e acesso** — Reservar espaço para progresso e erro. Evitar repetição durante a tentativa e conservar o foco.

### AuthAlert

Explicar falha de autenticação. Título, motivo sanitizado, orientação e Fechar.

- **Amostra** de 384 × 252 px, organização vertical.
- **Elementos internos** — `Button`.
- **Cores e efeitos observados** — `color.surface.group`, `elevation.dialog`, `color.text.primary`, `color.feedback.error`, `color.feedback.error-bg`, `color.action.primary`.
- **Layout e acesso** — Crescer verticalmente. Focar a ação fornecida e restaurar o foco após fechar por ação ou Escape. O fluxo de autenticação é responsável por decidir quando abrir o alerta.

### CaptionPreview

Conferir a legenda sobre o conteúdo. Fundo independente e texto de demonstração.

- **Amostra** de 648 × 112 px, organização vertical.
- **Cores e efeitos observados** — `color.caption.yellow`, `color.caption.black`.
- **Layout e acesso** — Respeitar o espaço disponível e apresentar o conteúdo pronto sobre fundo independente. A superfície é passiva para foco e ponteiro. O aplicativo prepara o conteúdo da legenda e controla a janela externa.

## Componentes herdados

Os componentes principais de menu e marca são referências do aplicativo nos quadros originais. A tabela usa o nome do componente
da biblioteca, que pode diferir do texto exibido. Cada menu de amostra mede 251 × 190 com
raio 18. Há uma linha de estado passiva, dois divisores e três comandos. O menu nativo deve
acomodar a largura das traduções e respeitar o posicionamento do sistema.

| Componente após o prefixo MenuLegenda · | Indicador | Captura | Aparência do exemplo |
| --- | --- | --- | --- |
| Desconectado | Offline | Iniciar indisponível | Escura |
| Conectando | Autenticando | Iniciar indisponível | Clara |
| Pronto para iniciar | Online | Iniciar disponível | Clara |
| Iniciando | Online | Iniciar bloqueado durante abertura | Clara |
| Captura em andamento | Online | Parar disponível | Escura |
| Encerrando | Online | Parar bloqueado durante encerramento | Escura |

As seis máscaras combinam os três tamanhos com as aplicações Claro e Escuro. As cinco versões
de Dock e Finder correspondem aos tamanhos de ícone listados em [Iconografia](#iconografia).
O símbolo do aplicativo mantém o mesmo nome acessível em cada estado da captura. Os valores
locais desses componentes foram preservados, inclusive o gradiente e as proporções da marca.

## Limites de uso

Os protótipos mostram interruptores binários, paletas de escolha única, seletores, grupos de linhas,
feedback na região da ação e diálogo de falha. A biblioteca evita controles genéricos sem
aplicação observada, como caixas de seleção, botões de rádio convencionais, chips removíveis,
tooltips e notificações flutuantes. Os botões de janela permanecem sob as convenções do macOS.
O vazio na legenda ao vivo corresponde à janela transparente.

## Verificação e pontos em aberto

### Inventário verificado no Penpot

| Item | Resultado da leitura |
| --- | --- |
| Tokens | 123 em três conjuntos ativos. São 55 em `primitives`, 45 em `semantic` e 23 em `modes/light`. |
| Estilos de biblioteca | 27 cores e 11 tipografias no grupo Subtitle. As dez cores de legenda estão no catálogo de tokens. |
| Controles | 8 famílias de variantes e 60 combinações nativas. Cada combinação representa um componente principal reutilizável. |
| Composições | 6 componentes principais. A paleta reutiliza Swatch, o ajuste reutiliza Slider e o rodapé reutiliza Button. O grupo de conexão combina estado, campo, interruptor e botões. O alerta inclui uma ação. A prévia possui texto e fundo próprios. |
| Integridade | Nenhuma combinação de propriedades repetida, nenhum erro de variante e nenhuma referência a nome de token ausente na releitura. A validação do arquivo retornou uma lista vazia. |

A releitura confirmou `color.text.primary` no campo e no seletor em consulta.
O interruptor ligado usa `color.surface.backdrop` para destacar o foco sobre o trilho azul.
O estado desligado usa `color.focus.ring`. Os efeitos e as cores indicados na ficha de cada
família correspondem a uma amostra das propriedades. O componente principal no Penpot
conserva os detalhes de cada camada.

### Correspondência com a implementação Flutter

A tabela cruza os nomes lidos no Penpot com os papéis disponíveis pela entrada pública. Para inspecionar os controles em uso, consulte a amostra de Controles e Composições. [Contrato de consumo](specs/009-design-system/contracts/design-system.md) · [Amostras Flutter](example/design_system/main.dart)

<details>
<summary>55 tokens primitivos e respectivos aliases</summary>

| Primitiva em `primitives` | Alias que determina o destino |
| --- | --- |
| `color.white` | `color.caption.white`, `color.surface.group`, `color.text.inverse` |
| `color.black` | `color.caption.black` |
| `color.slate.25` | `color.surface.field` |
| `color.slate.50` | `color.surface.panel` |
| `color.slate.100` | `color.surface.disabled` |
| `color.slate.200` | `color.border.divider` |
| `color.slate.500` | `color.border.control` |
| `color.slate.600` | `color.text.secondary`, `color.icon.default` |
| `color.slate.900` | `color.text.primary` |
| `color.slate.950` | `color.menu.dark` |
| `color.blue.50` | `color.surface.hover` |
| `color.blue.100` | `color.surface.pressed` |
| `color.blue.500` | `color.action.primary`, `color.focus.ring` |
| `color.blue.600` | `color.action.hover` |
| `color.blue.700` | `color.action.pressed`, `color.selection.text`, `color.feedback.info` |
| `color.blue.900` | `color.surface.backdrop` |
| `color.green.50` | `color.feedback.success-bg` |
| `color.green.300` | `color.menu.online-dark` |
| `color.green.700` | `color.feedback.success` |
| `color.red.50` | `color.feedback.error-bg` |
| `color.red.700` | `color.feedback.error` |
| `color.amber.800` | `color.feedback.warning` |
| `color.gray.500` | `color.caption.gray` |
| `color.red.500` | `color.caption.red` |
| `color.orange.500` | `color.caption.orange` |
| `color.yellow.500` | `color.caption.yellow` |
| `color.green.500` | `color.caption.green` |
| `color.blue.400` | `color.caption.blue` |
| `color.purple.500` | `color.caption.purple` |
| `color.brown.500` | `color.caption.brown` |
| `color.sky.300` | `color.brand.start` |
| `color.blue.800` | `color.brand.end` |
| `spacing.4` | `spacing.micro` |
| `spacing.8` | `spacing.compact` |
| `spacing.12` | `spacing.control` |
| `spacing.16` | `spacing.group` |
| `spacing.24` | `spacing.section` |
| `spacing.32` | `spacing.panel` |
| `radius.8` | `radius.field` |
| `radius.12` | `radius.navigation` |
| `radius.16` | `radius.group` |
| `radius.20` | `radius.dialog` |
| `radius.28` | `radius.window` |
| `radius.9999` | `radius.round` |
| `size.16` | `size.glyph` |
| `size.20` | `size.switch` |
| `size.22` | `size.swatch` |
| `size.24` | `size.icon` |
| `size.32` | `size.target` |
| `size.34` | `size.field` |
| `size.36` | `size.action` |
| `size.42` | `size.navigation` |
| `size.48` | `size.row` |
| `border.1` | `border.hairline` |
| `border.2` | `border.focus` |

</details>

<details>
<summary>45 tokens semânticos e 23 tokens do modo claro</summary>

| Conjunto | Token | Destino |
| --- | --- | --- |
| `semantic` | `spacing.micro` | `NevoAlpinaMetric.spacingMicro` |
| `semantic` | `spacing.compact` | `NevoAlpinaMetric.spacingCompact` |
| `semantic` | `spacing.control` | `NevoAlpinaMetric.spacingControl` |
| `semantic` | `spacing.group` | `NevoAlpinaMetric.spacingGroup` |
| `semantic` | `spacing.section` | `NevoAlpinaMetric.spacingSection` |
| `semantic` | `spacing.panel` | `NevoAlpinaMetric.spacingPanel` |
| `semantic` | `radius.field` | `NevoAlpinaMetric.radiusField` |
| `semantic` | `radius.navigation` | `NevoAlpinaMetric.radiusNavigation` |
| `semantic` | `radius.group` | `NevoAlpinaMetric.radiusGroup` |
| `semantic` | `radius.dialog` | `NevoAlpinaMetric.radiusDialog` |
| `semantic` | `radius.window` | Produto |
| `semantic` | `radius.round` | `NevoAlpinaMetric.radiusRound` |
| `semantic` | `size.glyph` | `NevoAlpinaMetric.sizeGlyph` |
| `semantic` | `size.switch` | `NevoAlpinaMetric.sizeSwitch` |
| `semantic` | `size.swatch` | `NevoAlpinaMetric.sizeSwatch` |
| `semantic` | `size.icon` | `NevoAlpinaMetric.sizeIcon` |
| `semantic` | `size.target` | `NevoAlpinaMetric.sizeTarget` |
| `semantic` | `size.field` | `NevoAlpinaMetric.sizeField` |
| `semantic` | `size.action` | `NevoAlpinaMetric.sizeAction` |
| `semantic` | `size.navigation` | `NevoAlpinaMetric.sizeNavigation` |
| `semantic` | `size.row` | `NevoAlpinaMetric.sizeRow` |
| `semantic` | `border.hairline` | `NevoAlpinaMetric.borderHairline` |
| `semantic` | `border.focus` | `NevoAlpinaMetric.borderFocus` |
| `semantic` | `color.menu.dark` | Produto |
| `semantic` | `color.menu.online-dark` | Produto |
| `semantic` | `color.brand.start` | Produto |
| `semantic` | `color.brand.end` | Produto |
| `semantic` | `color.caption.white` | Produto |
| `semantic` | `color.caption.black` | Produto |
| `semantic` | `color.caption.gray` | Produto |
| `semantic` | `color.caption.red` | Produto |
| `semantic` | `color.caption.orange` | Produto |
| `semantic` | `color.caption.yellow` | Produto |
| `semantic` | `color.caption.green` | Produto |
| `semantic` | `color.caption.blue` | Produto |
| `semantic` | `color.caption.purple` | Produto |
| `semantic` | `color.caption.brown` | Produto |
| `semantic` | `elevation.control` | `NevoAlpinaElevationRole.control` |
| `semantic` | `elevation.dialog` | `NevoAlpinaElevationRole.dialog` |
| `semantic` | `elevation.window` | Produto |
| `semantic` | `elevation.menu` | `NevoAlpinaElevationRole.menu` |
| `semantic` | `color.surface.backdrop` | `NevoAlpinaColorRole.surfaceBackdrop` |
| `semantic` | `opacity.panel` | `NevoAlpinaOpacityRole.panel` |
| `semantic` | `opacity.group` | `NevoAlpinaOpacityRole.group` |
| `semantic` | `opacity.caption` | Produto |
| `modes/light` | `color.surface.panel` | `NevoAlpinaColorRole.surfacePanel` |
| `modes/light` | `color.surface.group` | `NevoAlpinaColorRole.surfaceGroup` |
| `modes/light` | `color.surface.field` | `NevoAlpinaColorRole.surfaceField` |
| `modes/light` | `color.surface.disabled` | `NevoAlpinaColorRole.surfaceDisabled` |
| `modes/light` | `color.surface.hover` | `NevoAlpinaColorRole.surfaceHover` |
| `modes/light` | `color.surface.pressed` | `NevoAlpinaColorRole.surfacePressed` |
| `modes/light` | `color.text.primary` | `NevoAlpinaColorRole.textPrimary` |
| `modes/light` | `color.text.secondary` | `NevoAlpinaColorRole.textSecondary` |
| `modes/light` | `color.text.inverse` | `NevoAlpinaColorRole.textInverse` |
| `modes/light` | `color.icon.default` | `NevoAlpinaColorRole.iconDefault` |
| `modes/light` | `color.border.divider` | `NevoAlpinaColorRole.borderDivider` |
| `modes/light` | `color.border.control` | `NevoAlpinaColorRole.borderControl` |
| `modes/light` | `color.action.primary` | `NevoAlpinaColorRole.actionPrimary` |
| `modes/light` | `color.action.hover` | `NevoAlpinaColorRole.actionHover` |
| `modes/light` | `color.action.pressed` | `NevoAlpinaColorRole.actionPressed` |
| `modes/light` | `color.focus.ring` | `NevoAlpinaColorRole.focusRing` |
| `modes/light` | `color.selection.text` | `NevoAlpinaColorRole.selectionText` |
| `modes/light` | `color.feedback.success` | `NevoAlpinaColorRole.feedbackSuccess` |
| `modes/light` | `color.feedback.warning` | `NevoAlpinaColorRole.feedbackWarning` |
| `modes/light` | `color.feedback.error` | `NevoAlpinaColorRole.feedbackError` |
| `modes/light` | `color.feedback.info` | `NevoAlpinaColorRole.feedbackInfo` |
| `modes/light` | `color.feedback.success-bg` | `NevoAlpinaColorRole.feedbackSuccessBackground` |
| `modes/light` | `color.feedback.error-bg` | `NevoAlpinaColorRole.feedbackErrorBackground` |

</details>

As medidas correspondem a pixels lógicos do Flutter. Os aliases apontam para [cores](lib/features/design_system/presentation/foundations/nevo_alpina_colors.dart), [métricas](lib/features/design_system/presentation/foundations/nevo_alpina_metrics.dart) e [efeitos](lib/features/design_system/presentation/foundations/nevo_alpina_effects.dart). O aviso usa `#8C5E08` para preservar 4,5∶1 nas superfícies claras de referência. A ação e o foco mantêm papéis independentes apesar de partilharem a mesma primitiva. O contorno do trilho usa `borderControl` para distinguir o limite interativo e a opção de alto contraste reforça o sinal. [Pesquisa de contraste](specs/009-design-system/research.md#contraste-e-preferências-de-acessibilidade)

Os destinos de produto concentram quatro grupos. `color.menu.*` e `color.brand.*` preservam o menu nativo e a identidade. `color.caption.*` e `opacity.caption` são entradas de produto para a paleta e a prévia. `radius.window` e `elevation.window` ficam com a moldura nativa. As primitivas compartilhadas continuam disponíveis por seus papéis genéricos.

| Estilos no grupo Subtitle | Destino |
| --- | --- |
| `action.hover`, `action.pressed`, `action.primary`, `border.control`, `border.divider`, `feedback.error-bg`, `feedback.error`, `feedback.info`, `feedback.success-bg`, `feedback.success`, `feedback.warning`, `focus.ring`, `icon.default`, `selection.text`, `surface.disabled`, `surface.field`, `surface.group`, `surface.hover`, `surface.panel`, `surface.pressed`, `text.inverse`, `text.primary`, `text.secondary` | 23 estilos mapeados aos tokens homônimos de `modes/light` na tabela anterior. |
| `brand.end`, `brand.start`, `menu.dark`, `menu.online-dark` | 4 estilos mapeados aos tokens homônimos de `semantic` e reservados para menu e identidade do produto. |
| `Action`, `Body`, `Caption`, `Display`, `Heading`, `Help`, `Label`, `Status`, `Title` | 9 entradas homônimas de `NevoAlpinaTextRole`. Flutter usa a família do sistema com fallback da plataforma, preservando corpo, peso e entrelinha do catálogo. |
| `Menu`, `Subtitle` | 2 estilos reservados para o comando nativo e a janela de legenda. |

| Referências herdadas | Destino no produto |
| --- | --- |
| `MenuLegenda · Captura em andamento`, `MenuLegenda · Conectando`, `MenuLegenda · Desconectado`, `MenuLegenda · Encerrando`, `MenuLegenda · Iniciando`, `MenuLegenda · Pronto para iniciar` | 6 estados da apresentação de captura no menu macOS. |
| `Máscara · 100 · Claro`, `Máscara · 100 · Escuro`, `Máscara · 18 · Claro`, `Máscara · 18 · Escuro`, `Máscara · 24 · Claro`, `Máscara · 24 · Escuro` | 6 aplicações do símbolo monocromático por fundo e tamanho. |
| `Dock e Finder · 144`, `Dock e Finder · 16`, `Dock e Finder · 32`, `Dock e Finder · 48`, `Dock e Finder · 80` | 5 versões do ícone do produto para Dock e Finder. |

| Família ou composição do catálogo | API Flutter | Estados e adaptação |
| --- | --- | --- |
| Button | `NevoAlpinaButton` | 11 combinações. A espera preserva a largura e usa um símbolo estático acompanhado de um nome acessível. |
| TextField | `NevoAlpinaTextField` | 8 combinações. O foco e a borda de erro coexistem. A consulta permite ler e copiar. |
| Select | `NevoAlpinaSelect` | 6 combinações. A opção indisponível continua legível e a navegação provisória termina por confirmação ou Escape. |
| Switch | `NevoAlpinaSwitch` | 10 combinações. A posição e o valor semântico acompanham a escolha. |
| NavigationItem | `NevoAlpinaNavigationItem` | 8 combinações. Seleção e foco têm sinais próprios. |
| Swatch | `NevoAlpinaSwatch` | 8 combinações. A marca mantém contraste sobre a cor composta e a ausência de cor tem um símbolo próprio. |
| Slider | `NevoAlpinaSlider` | 5 combinações. O contorno do indicador e o trilho usam papéis funcionais. |
| ConnectionStatus | `NevoAlpinaStatusIndicator` | 4 combinações. Uma região semântica estável reúne rótulo e mensagem. |
| CaptionPalette | `NevoAlpinaColorPalette` | Reutiliza a apresentação da amostra de cor e oferece uma parada de Tab para o grupo. |
| CaptionAdjustment | `NevoAlpinaAdjustment` | Reutiliza o slider e conserva valor, unidade e orientação em bloqueio. |
| ActionBar | `NevoAlpinaActionBar` | Reutiliza botões e indicador. As ações podem quebrar linha sem trocar a ordem de foco. |
| ConnectionGroup | `NevoAlpinaControlGroup` | Reúne controles, ação e estado fornecidos. A superfície fica opaca sob preferência de redução de transparência. |
| AuthAlert | `NevoAlpinaFeedbackDialog` | Rota modal com tema atualizado pela âncora e restauração de foco. |
| CaptionPreview | `NevoAlpinaContentPreview` | A opacidade afeta o fundo da prévia e a leitura do conteúdo permanece disponível. |

### Alcance da conferência

- A página Components contém 11 quadros e o grupo ocultável `Hide this to quit notes`.
  A ficha de contexto e os três pares de marcador e nota remetem ao [handoff](FLUTTER-HANDOFF.md#notas-do-quadro-10).
- A releitura final encontrou 626 de 803 elementos com ao menos um vínculo de token.
  O total inclui contêineres estruturais, anotações e instâncias dos ativos herdados.
  Nos 66 componentes novos e seus descendentes, a inspeção de preenchimentos e traços
  não encontrou cores sem vínculo. A tipografia usa estilos nativos. A contagem de elementos
  vinculados não mede cobertura de todas as propriedades geométricas.
- A comparação de Page 1 e Page 1 (copiar) antes e depois preservou os identificadores,
  nomes, limites, preenchimentos sólidos e respectivas opacidades, textos e vínculos de tokens.
  Cada página original manteve dez quadros.
- As exportações dos onze quadros foram revisadas. A checagem de limites não encontrou
  texto excedendo o elemento pai em mais de 2 px. A revisão de 06 corrigiu a posição das
  máscaras nos fundos de destino. Em 09, a remoção das bordas dos grupos deixou os anéis de
  foco visíveis por inteiro.
- O mapa portátil reúne 83 entradas, das quais 17 são preexistentes. As referências do YAML
  e os links locais foram conferidos. Os testes de interação e de tecnologia assistiva
  permanecem no roteiro de aceite futuro.

### Revisão visual

A capa identifica o produto pelo balão e pela onda. O quadro 02 separa as cores de leitura
dos papéis da interface. O quadro 03 usa textos da própria aplicação para comparar as
hierarquias. O quadro 04 mostra proporções de espaço e de colunas. O quadro 09 põe lado a lado
as interações de cada controle e distingue estado de conexão de ação disponível.

Na verificação de estilo com `penpot-anti-slop` (listas 2026.10.1), a sondagem intermediária
sinalizou Inter e sombras azuladas. Os dois recursos já pertencem à identidade do produto.
A revisão das exportações 01–04 e 09 classificou esses sinais como herdados. A pontuação
de genericidade nessa amostra foi 0/100, com zero ocorrências contabilizadas.
Esse indicador avalia padrões visuais genéricos. O contraste e a usabilidade exigem
verificações próprias.

### Decisões que dependem de revisão humana

#### Próxima revisão de design

- [x] Confirmar ou ajustar o azul de hover (`color.action.hover`, `#0E56BA`). R: Vamos manter #0E56BA.
- [x] Confirmar ou ajustar o âmbar de aviso (`color.feedback.warning`, `#805500`). R: Vamos nos aproximar do dourado #CA8B0C.
- [x] Revisar as alturas propostas para botões, campos e linhas (36, 34 e 48 px). R: Manter OK
- [X] Revisar os raios de navegação, grupos e diálogos (12, 16 e 20 px). R:  Manter OK
- [X] Conferir se o foco permanece distinto da seleção nas paletas e na navegação lateral. Manter OK
- [X] Decidir como tratar a legenda amarela sobre cenas claras. Com fundo preto a 60% sobre branco, o contraste é de 4,42∶1, abaixo da meta de 4,5∶1 para texto comum. R: Não é regra do design system, aqui o usuário definirá sua experiência. Remover essa preocupação.
- [X] Definir a aparência escura de Preferências com base nos materiais do macOS. A referência escura atual cobre apenas o menu. R: Não haverá por enquanto esquema dark. Não vamos evoluir por enquanto, mas manter as definições que já existem para futura evolução.
- [X] Confirmar se a escolha **Sem cor** deve desativar o ajuste associado e preservar seu valor. R: Não é regra/definição do design system. é regra de negocio da aplicação, pode ignorar esse item.
- [X] Revisar os textos de **Confirmar** e **Conectar** para distinguir o rascunho da configuração em uso. R: Substituir Confirmar por Aplicar. Porém, isso é regra da aplicação e não do design system.
- [X] Conferir se as mensagens de falha indicam quando corrigir o arquivo e quando tentar novamente. R: Manter como estar. É regra writter está mais relacionado a aplicação e não a definições do design system.
- [X] Registrar a decisão final sobre o sistema de design e os textos. R: Vamos utlizar e em nova demanda futura atualizar os protótipos com os componentes e fundamentos definidos no design system.

A aplicação aos protótipos e o início da implementação aguardam autorização explícita.

#### Validações futuras no macOS

Executar estes itens em uma etapa posterior, conforme o [roteiro de aceite](FLUTTER-HANDOFF.md#aceite-futuro-no-macos). Todos os teste abaixo serão validados em uma demanda futura.

- [ ] Verificar a navegação por teclado e o retorno do foco após fechar diálogos.
- [ ] Conferir os anúncios de estado, valor, unidade e erro com VoiceOver.
- [ ] Verificar a janela de 480 × 320 com texto ampliado, rolagem e acesso às ações.
- [ ] Conferir os materiais nativos e o contraste nas aparências clara e escura.
- [ ] Testar Aumentar Contraste, incluindo a visibilidade da parte inativa do trilho do slider.
- [ ] Testar Reduzir Transparência nas superfícies da janela e do menu.
- [ ] Testar Reduzir Movimento durante a autenticação e as transições da legenda.
