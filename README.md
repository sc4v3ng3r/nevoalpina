# Névoa alpina

**Português** · [English](README.en.md)

Névoa alpina é uma biblioteca de componentes visuais para aplicações Flutter
no macOS. O sistema foi desenhado como objeto de estudo e como base para o
desenvolvimento do **Subtitle Generator**, um aplicativo desktop de
transcrição simultânea, para a barra de menus, as preferências e as legendas.

> Biblioteca em revisão. O tema claro é a implementação atual; o tema escuro,
> os padrões de validação no macOS e algumas composições da folha de
> referência continuam em evolução.
>
> Este DS não pretende, no estado atual, ser um design system produtivo,
> agnóstico ou uma proposta de novas tendências visuais e comportamentais.
> Ele é contextual, específico ao Subtitle Generator e destinado também ao
> estudo de fundamentos, componentes e acessibilidade.

## Visão do sistema

O DS organiza a interface em quatro níveis:

1. **Fundamentos** — papéis semânticos de cor, texto, métricas e efeitos.
2. **Componentes** — controles independentes, estados e ações acessíveis.
3. **Composições** — grupos e padrões que resolvem fluxos completos.
4. **Acessibilidade** — teclado, VoiceOver, contraste, movimento e texto ampliado.

A biblioteca usa o Flutter SDK e o `flutter_svg` apenas para renderizar os
ícones. Os componentes não dependem de uma biblioteca de UI externa e podem
ser adotados por uma aplicação Flutter que já tenha seu próprio `MaterialApp`.

## Instalação

Enquanto o pacote estiver em desenvolvimento local, adicione-o ao
`pubspec.yaml` da aplicação com uma dependência de caminho:

```yaml
dependencies:
  git: 
    url: https://github.com/sc4v3ng3r/nevoalpina.git
    ref: main
```

Em seguida:

```bash
flutter pub get
```

## Começo rápido

O tema é fornecido por `NevoAlpinaTheme`. A implementação atual começa pelo
tema claro:

```dart
import 'package:flutter/material.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() {
  runApp(
    NevoAlpinaTheme(
      data: NevoAlpinaThemeData.light(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: NevoAlpinaButton(
              label: 'Confirmar',
              onPressed: () {},
            ),
          ),
        ),
      ),
    ),
  );
}
```

O tema pode ser aplicado ao app inteiro ou a uma região menor:

```dart
NevoAlpinaTheme.region(
  overrides: NevoAlpinaThemeOverrides(
    colors: {
      NevoAlpinaColorRole.actionPrimary: const Color(0xFF075FD0),
    },
  ),
  child: const MyPreferences(),
)
```

Os overrides são herdados e podem ser usados apenas no subtree que os
necessita. Valores não informados continuam vindo do tema ancestral.

## Fundamentos

### Cores

As cores são consumidas por papéis semânticos, não por nomes de tinta.
Isso permite alterar uma superfície ou um estado sem espalhar valores
hardcoded pelo aplicativo.

![Paleta de cores e legenda do Névoa alpina](docs/images/colors.png)

| Papel | Uso |
| --- | --- |
| `surfacePanel` | Fundo principal da janela ou do painel |
| `surfaceGroup` | Fundo de um grupo de controles |
| `surfaceField` | Campo editável ou seletor |
| `surfaceDisabled` | Controle indisponível |
| `surfaceHover` / `surfacePressed` | Interação pontual e pressionada |
| `textPrimary` / `textSecondary` | Conteúdo principal e apoio |
| `textInverse` | Texto sobre ação preenchida |
| `borderControl` / `borderDivider` | Limite do controle e separação |
| `actionPrimary` / `actionHover` / `actionPressed` | Estados da ação principal |
| `focusRing` | Anel externo de foco |
| `feedbackSuccess` / `feedbackWarning` / `feedbackError` / `feedbackInfo` | Estados informativos |

A paleta de legenda usa `white`, `black`, `gray`, `red`, `orange`,
`yellow`, `green`, `blue`, `purple` e `brown`. O usuário escolhe a cor
de leitura; o DS não presume que uma única cor sirva a todos os vídeos.

### Tipografia

O tema claro resolve estilos contra a fonte do sistema da plataforma.
Os tamanhos são expressos em px, com entreletra zero.

![Escala tipográfica do Névoa alpina](docs/images/typography.png)

| Papel | Tamanho / linha | Peso |
| --- | ---: | ---: |
| `display` | 32 / 40 | 700 |
| `title` | 21 / 26 | 700 |
| `heading` | 16 / 20 | 600 |
| `label` | 15 / 20 | 500 |
| `action` | 14 / 20 | 600 |
| `body` | 14 / 20 | 400 |
| `status` | 13 / 18 | 600 |
| `help` | 13 / 18 | 400 |
| `caption` | 12 / 15 | 400 |

O texto deve respeitar o `TextScaler` da aplicação. O DS não fixa o texto
em uma altura absoluta quando o usuário amplia a fonte.

### Espaço, forma e efeito

O ritmo base é 4 px:

| Token | Valor |
| --- | ---: |
| `spacingMicro` | 4 px |
| `spacingCompact` | 8 px |
| `spacingControl` | 12 px |
| `spacingGroup` | 16 px |
| `spacingSection` | 24 px |
| `spacingPanel` | 32 px |

Os raios de referência são `field` 8 px, `navigation` 12 px, `group` 16 px,
`dialog` 20 px e `round` infinito. A borda de controle tem 1 px; o foco
visível usa 2 px.

Elevação é aplicada por intenção:

| Papel | Deslocamento Y / desfoque |
| --- | --- |
| `control` | 2 / 4 |
| `dialog` | 9 / 24 |
| `menu` | 10 / 24 |

Os fundos podem usar opacidade de painel 97% e de grupo 81%. Quando
`Reduzir Transparência` estiver ativo, a interface deve usar superfícies
opacas.

## Componentes

Os componentes recebem o tema pela árvore e preservam estados internos
quando o proprietário não envia uma nova seleção.

![Variações e estados dos componentes](docs/images/components.png)

| Componente | Responsabilidade |
| --- | --- |
| `NevoAlpinaButton` | Ação primária ou secundária, com loading e bloqueio |
| `NevoAlpinaTextField` | Entrada de texto, ajuda, unidade, erro e leitura |
| `NevoAlpinaSelect<T>` | Escolha confirmada em menu, com valor separado do rótulo |
| `NevoAlpinaSwitch` | Estado binário com foco, hover, pressão e bloqueio |
| `NevoAlpinaNavigationItem` | Destino comum ou selecionado |
| `NevoAlpinaSwatch` | Amostra de cor e marca de seleção |
| `NevoAlpinaSlider` | Ajuste contínuo ou dividido, com valor e unidade |
| `NevoAlpinaStatusIndicator` | Estado passivo: neutro, progresso, sucesso ou erro |
| `NevoAlpinaIcon` | Ícone visual com semântica opcional |

Os componentes suportam os estados apresentados na folha de referência:

- padrão;
- hover;
- pressão;
- foco;
- bloqueado;
- seleção ou valor ativo;
- loading, erro ou consulta quando aplicável.

O estado visual não deve alterar a posição do conteúdo. Controles ativos
mantêm a mesma dimensão em todos os estados.

## Composições

As composições fornecem blocos para montar preferências e fluxos completos:

| Composição | Uso |
| --- | --- |
| `NevoAlpinaControlGroup` | Agrupa rótulos e controles em uma seção |
| `NevoAlpinaOptionContentRow` | Associa uma opção a conteúdo ou descrição |
| `NevoAlpinaActionBar` | Ações, estado de rascunho e confirmação |
| `NevoAlpinaColorPalette<T>` | Paleta de cores com seleção e rótulo |
| `NevoAlpinaSliderAdjustment` | Rótulo, slider, valor e unidade |
| `NevoAlpinaFeedbackDialog` | Recuperação, motivo e ação de fechamento |
| `NevoAlpinaContentPreview` | Prévia de conteúdo com fundo e opacidade |

Esses blocos atendem aos padrões da folha de referência, como
`CaptionPalette`, `CaptionAdjustment`, `ActionBar`, `ConnectionGroup`,
`AuthAlert` e `CaptionPreview`. Fluxos específicos podem combinar os
componentes e composições acima sem copiar estilos internos.

## Acessibilidade

Os controles são projetados para trabalhar com teclado e VoiceOver:

- `Tab` percorre a ordem de leitura.
- `Space` ativa switches e ações.
- `Enter` ativa ações quando suportado.
- `Escape` cancela menus e dispensa diálogos.
- o foco usa um anel de 2 px;
- nomes semânticos anunciam valor, unidade e estado;
- texto comum deve manter contraste de 4,5:1;
- sinais essenciais devem manter contraste de 3:1;
- transparência, movimento e contraste podem ser adaptados.

Preferências de acessibilidade do host podem ser fornecidas ao tema:

```dart
NevoAlpinaTheme(
  data: NevoAlpinaThemeData.light(),
  accessibilityPreferences:
      const NevoAlpinaAccessibilityPreferences(
    highContrast: true,
    reduceTransparency: true,
    reduceMotion: true,
  ),
  child: const MyApp(),
)
```

As preferências do host são combinadas com os sinais de `MediaQuery`.
O sistema também deve preservar o foco ao fechar um diálogo e manter
uma coluna de rolagem em janelas menores que 480 x 320 px.

## Aplicativo de referência

O diretório `example/` contém um host isolado com as telas de controles,
composições e estados. Para executar:

```bash
cd example
flutter run -d macos
```

O host permite revisar o sistema sem acoplar a biblioteca ao app de
produção.

## Status e limites atuais

- o DS é um objeto de estudo contextual para o Subtitle Generator;
- não é uma proposta de DS produtivo, agnóstico ou de novas tendências;
- tema claro implementado;
- componentes e blocos de composição disponíveis pelo export público;
- overrides locais por cor, métrica, efeito e tipografia;
- preferência de alto contraste, redução de transparência e redução de movimento;
- tema escuro ainda não disponível como tema catalogado;
- validação de teclado, VoiceOver, contraste e redimensionamento no macOS
  deve ser registrada por release;
- padrões específicos de conexão e autenticação podem ser compostos,
  mas ainda não possuem APIs dedicadas.

## Qualidade

Execute os testes e a análise estática do pacote:

```bash
flutter test
flutter analyze
```

Os testes de widgets cobrem estados visuais, interação, semântica,
sincronização de valores e comportamento de foco dos componentes.

## Folha de referência

A folha completa do Penpot está disponível como PDF:

- [Névoa alpina · sistema de design](docs/névoa-alpina-ds.pdf)

Ela reúne a apresentação do sistema, fundamentos, componentes, composições,
aparência do macOS e critérios de acessibilidade. As imagens deste README
foram extraídas dessa mesma referência.

## Licença

Consulte o arquivo `LICENSE`.
