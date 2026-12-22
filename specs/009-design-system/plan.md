# Implementation Plan — Biblioteca interna Névoa alpina

**Branch** — `feature/009-design-system` | **Data** — 2026-12-21 | **Spec** — [spec.md](spec.md)

## Summary

Entregar primeiro os fundamentos e o tema claro, depois as oito famílias de componentes e as seis composições reutilizáveis. A biblioteca terá um ponto de entrada em `lib/features/design_system/design_system.dart` e usará apenas o SDK. Cada consumidor fornece conteúdo, valores e ações. A biblioteca resolve aparência e cuida da interação e da acessibilidade de seus elementos.

As telas **Controles** e **Composições** entram depois da biblioteca. Servem para inspecionar instâncias representativas com dados fictícios. A matriz de variantes e as transições de maior risco ficam em testes isolados. A ordem de entrega prioriza o código reutilizável e mantém os critérios de aceite da [especificação](spec.md).

## Technical Context

| Aspecto | Decisão |
| --- | --- |
| Linguagem e SDK | Dart `^3.14.2` e Flutter `>=3.50.0` conforme o lockfile. SDK local conferido em Flutter 3.50.2 e Dart 3.14.2. |
| Plataforma | macOS 14.2 ou superior para o piloto. O layout usa restrições em pixels lógicos e respeita `TextScaler`. |
| Projeto e dependências | Feature de apresentação no pacote existente. Flutter para os widgets e `flutter_test` para a verificação determinística, ambos do SDK. |
| API e documentação | Tipos públicos próprios com prefixo `NevoAlpina`. Comentários `///` no ponto de entrada, nas declarações exportadas e nos membros públicos próprios de consumo, incluídos junto de cada implementação. O aceite gera a referência com `dart doc`. [Contrato da documentação](contracts/design-system.md#documentação-da-api) |
| Estado e armazenamento | Valores de uso vêm do chamador. Foco, ponteiro e interações transitórias ficam em memória, com os recursos descartados por quem os cria. |
| Aparência | Tema claro com papéis tipados e resolução parcial pela ordem instância → região mais próxima que define o atributo → tema geral → padrão. A fonte de interface vem da tipografia do SDK adequada à plataforma. As nove métricas tipográficas do catálogo são próprias da biblioteca. |
| Validação | Formato, análise estática, testes de widgets e valores, conferência de contraste e revisão de teclado e VoiceOver em host macOS isolado. Casos BDD serão associados aos IDs de tarefa quando `tasks.md` for gerado. |
| Escala | Oito famílias, 60 combinações, seis composições e duas amostras. O inventário rastreia 123 tokens, 27 estilos de cor, 11 estilos tipográficos e 17 referências herdadas. |
| Comportamento observado | Atualizar o tema preserva edição, seleção, foco e ações. A interface reorganiza seu conteúdo e mantém as ações acessíveis nos tamanhos, escalas de texto e idiomas de SC-005. |

## Constitution Check

| Regra | Antes da pesquisa | Após o desenho |
| --- | --- | --- |
| Qualidade e cobertura | Verificar estados, personalização, reflow e acessibilidade nos limites da especificação. | O [guia de validação](quickstart.md) prevê análise, testes determinísticos, revisão macOS isolada e evidências por critério. A CI deve confirmar testes, análise e 80% de cobertura de linha de regras de negócio antes do merge. A feature introduz regras de apresentação. |
| Arquitetura e simplicidade | Separar aparência, interação e regras do consumidor. Limitar dependências ao SDK. | Fundamentos, tema, componentes e composições ficam em apresentação. A fronteira pública recebe entradas e emite intenções. O estado local de interação se apoia em widgets e controles do SDK. |
| Plataforma e acessibilidade | Proteger a independência da biblioteca em relação à janela do produto. | A [interface de consumo](contracts/design-system.md) define foco, semântica, teclado e preferências acessíveis. O Runner padrão do SDK hospeda a revisão em um diretório temporário. |
| Fluxo e aprovação | Planejar a feature na branch dedicada e preservar os artefatos que definem o escopo. | A implementação segue após aprovação registrada de `spec.md`, `plan.md` e `tasks.md`, ou autorização antecipada explícita, conforme a [constituição](../../.specify/memory/constitution.md). |

Resultado do gate de planejamento — atendido antes e depois do desenho.

## Project Structure

### Documentation (this feature)

```text
specs/009-design-system/
├── plan.md
├── research.md
├── data-model.md
├── contracts/
│   └── design-system.md
└── quickstart.md
```

### Source Code (repository root)

```text
lib/features/design_system/
├── design_system.dart
└── presentation/
    ├── foundations/
    ├── theme/
    ├── components/
    └── compositions/
example/design_system/
└── main.dart
test/features/design_system/
└── presentation/
```

**Structure Decision** — O módulo segue o agrupamento por feature do repositório. Fundamentos declaram valores e papéis. O tema combina padrões e ajustes por escopo. Componentes usam o tema para renderizar e emitir intenções. Composições agrupam componentes e coordenam layout e foco. Consumidores, exemplos e testes de contrato usam o ponto de entrada público. O SDK fornece entrada, semântica, atalhos e outros mecanismos de apresentação. A responsabilidade arquitetural desta feature é a camada de UI, conforme a separação de responsabilidades recomendada pelo Flutter. [Guia de arquitetura Flutter](https://docs.flutter.dev/app-architecture/guide)

O código de amostra é um alvo Dart com duas telas. A revisão macOS usa um Runner padrão gerado em diretório temporário com os fontes da biblioteca e das amostras. O Runner do produto é um agente de menu cuja janela nasce oculta e cuja abertura passa pelo fluxo de Preferências. [Configuração da janela](../../macos/Runner/Base.lproj/MainMenu.xib) · [Runner atual](../../macos/Runner/MainFlutterWindow.swift)

O ajuste numérico de Preferências já recebe uma função de formatação para representar o valor visualmente e na leitura por tecnologia assistiva. A biblioteca aplica a mesma convenção com os widgets do SDK. [Ajuste numérico atual](../../lib/features/subtitle_preferences/presentation/widgets/subtitle_numeric_control.dart)

## Sequência de desenvolvimento

| Ordem | Entrega e ponto de verificação | Requisitos e critérios |
| --- | --- | --- |
| 1 | **Fundamentos e tema.** Implementar valores compartilháveis, papéis semânticos, nove estilos tipográficos, tema claro e precedência parcial. Documentar o ponto de entrada e a API pública em código. Rastrear no catálogo o destino de cada referência à medida que for incorporada. Verificar papéis independentes de ação e foco, composição de superfícies e resolução de tema. | FR-001 a FR-004, FR-007, FR-010, FR-013 · SC-001, SC-004, SC-006 |
| 2 | **Componentes.** Entregar as oito famílias e suas 60 combinações, com entradas do chamador e estado de interação local nos controles aplicáveis. Implementar teclado, ponteiro, foco, mensagens e semântica junto da documentação pública de cada família. Conferir cedo os casos críticos de espera, edição, seleção indisponível e anúncio de estado. | FR-004, FR-005, FR-008, FR-010, FR-011, FR-013 · SC-002, SC-004, SC-006 |
| 3 | **Composições.** Montar os seis padrões com componentes da biblioteca e conteúdo do chamador. Verificar layout, preservação de valores, paleta com uma parada de Tab, retorno de foco do aviso e prévia passiva. Documentar as composições no código e completar a documentação de consumo e o rastreamento do inventário. | FR-001, FR-006 a FR-008, FR-010 a FR-013 · SC-001, SC-002, SC-006 |
| 4 | **Amostras.** Reunir as instâncias em Controles e Composições e reutilizar a paleta nas duas com conteúdos diferentes. Usar o [protótipo](design.md) como referência de organização. | FR-001, FR-009, FR-012 · SC-003, SC-005 |
| 5 | **Aceite.** Completar os casos parametrizados de variantes e composições, a matriz de acessibilidade e layout e a evidência do catálogo. Executar análise, suíte de testes, geração da referência da API e revisão macOS. | FR-001 a FR-013 · SC-001 a SC-007 |

A etapa de aceite consolida a cobertura. Os testes de maior risco acompanham a construção da biblioteca para evitar retrabalho em foco, edição e interação. As amostras começam quando fundamentos, componentes e composições que elas usam estiverem disponíveis.

A [pesquisa](research.md) registra decisões e cálculos. O [modelo](data-model.md) descreve os valores, estados e relações sem persistência. O [contrato](contracts/design-system.md) documenta entradas, callbacks e efeitos esperados.

## Complexity Tracking

O desenho atende à constituição sem desvios. As fronteiras propostas correspondem a responsabilidades de apresentação e à extração futura prevista na especificação.
