---
description: "Tarefas de implementação e validação da biblioteca Névoa alpina"
---

# Tasks — Biblioteca interna Névoa alpina

**Entrada** — [Especificação](spec.md), [plano](plan.md), [pesquisa](research.md), [modelo de apresentação](data-model.md), [contrato de consumo](contracts/design-system.md) e [guia de validação](quickstart.md).

**Pré-requisito** — Registrar a aprovação de spec, plan e tasks, ou a autorização antecipada do escopo, conforme a [constituição do projeto](../../.specify/memory/constitution.md). Usar a branch `feature/009-design-system`.

**Autorização registrada** — Em 2026-12-21, o pedido `$speckit-implement` autorizou as fases 1 e 2 (T001–T008). A solicitação de continuidade autorizou as fases 3 e 4 (T009–T017). Em seguida, o pedido de implementação da fase 5 autorizou T018–T024. A autorização das fases 6 e 7 também incluiu a gestão de estado interno dos controles indicados.

**Ordem de trabalho** — Fundamentos e tema claro, controles, personalização e composições. As telas de amostra entram depois da biblioteca. A validação de cada grupo usa instâncias isoladas, e o aceite consolida a cobertura.

**Evolução da API** — O estado interno dos controles foi incorporado nesta entrega. A integração com `ThemeData` segue registrada para uma feature posterior. [Registro de evolução](follow-up.md)

## Formato e caminhos

Cada tarefa usa `[ID] [P?] [US?]` após a caixa de seleção. `[P]` indica escrita em arquivos distintos e execução em paralelo após as dependências declaradas. Os caminhos são relativos à raiz do repositório. Os testes de contrato usam a entrada pública `package:subtitle_generator/features/design_system/design_system.dart` e identificam a tarefa e o cenário com `SCENARIO`, `GIVEN`, `WHEN` e `THEN`. Definir os casos de cada grupo antes do respectivo código, usando as entradas do contrato, e executar assim que o grupo estiver exportado.

Usar o prefixo `NevoAlpina` em tipos públicos próprios e `nevo_alpina_` nos arquivos previstos com prefixo. Nas tarefas que definem a API de consumo, escrever ou atualizar os comentários `///` junto às declarações exportadas e aos membros públicos próprios conforme FR-013. [Contrato da documentação](contracts/design-system.md#documentação-da-api)

## Fase 1 — Preparação

- [X] T001 Conferir Flutter e Dart contra `pubspec.yaml` e `pubspec.lock`. Usar as configurações de análise existentes em `analysis_options.yaml` e verificar a resolução do lockfile conforme `specs/009-design-system/quickstart.md`.

## Fase 2 — Fundamentos e tema claro

**Objetivo** — Entregar os valores visuais, os papéis semânticos, a escala tipográfica e o tema que todos os controles consomem. Cobre FR-001, FR-002, FR-003 e FR-004 e fornece a base para FR-007 e FR-010.

- [X] T002 [P] Definir primitivas, aliases e papéis de cor em `lib/features/design_system/presentation/foundations/nevo_alpina_colors.dart`, preservando a independência de ação e foco e a decisão do âmbar funcional. Usar o [catálogo de cores](../../DESIGN-SYSTEM.md#cores-da-interface-clara) e a [pesquisa de contraste](research.md#contraste-e-preferências-de-acessibilidade). Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Fundamento.nome`, `Fundamento.grupo`, `Fundamento.valor`, `Fundamento.papel semântico` e `Fundamento.primitiva`.
- [X] T003 [P] Implementar os nove estilos de interface com fonte e fallback de plataforma em `lib/features/design_system/presentation/foundations/nevo_alpina_typography.dart`, conforme a [pesquisa tipográfica](research.md#tipografia). Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Escala tipográfica.família`, `Escala tipográfica.fallbacks`, `Escala tipográfica.estilos`, `Escala tipográfica.corpo`, `Escala tipográfica.peso`, `Escala tipográfica.entrelinha` e `Escala tipográfica.entreletras`.
- [X] T004 [P] Implementar espaçamentos, tamanhos, formas, bordas e dimensões de ícones em `lib/features/design_system/presentation/foundations/nevo_alpina_metrics.dart`, e elevação e opacidade em `lib/features/design_system/presentation/foundations/nevo_alpina_effects.dart`. Usar os papéis compartilháveis do [catálogo](../../DESIGN-SYSTEM.md#espaço-tamanho-e-forma). Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Fundamento.nome`, `Fundamento.grupo`, `Fundamento.valor`, `Fundamento.papel semântico` e `Fundamento.primitiva`.
- [X] T005 [P] Implementar `NevoAlpinaAccessibilityPreferences` em `lib/features/design_system/presentation/theme/nevo_alpina_accessibility_preferences.dart`, combinando preferências do host e sinais do SDK. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Preferências de acessibilidade.contraste aumentado`, `Preferências de acessibilidade.transparência reduzida` e `Preferências de acessibilidade.movimento reduzido`.
- [X] T006 Montar `NevoAlpinaThemeData`, o padrão claro e `NevoAlpinaThemeOverrides` por atributo em `lib/features/design_system/presentation/theme/nevo_alpina_theme_data.dart`. Fornecer a aplicação de ajustes parciais sobre um tema resolvido. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Tema efetivo.cores`, `Tema efetivo.tipografia`, `Tema efetivo.espaçamento`, `Tema efetivo.tamanhos`, `Tema efetivo.formas`, `Tema efetivo.bordas`, `Tema efetivo.elevação`, `Tema efetivo.opacidade` e `Tema efetivo.ícones`.
- [X] T007 Implementar `NevoAlpinaTheme` com acesso ao tema efetivo e fallback claro em `lib/features/design_system/presentation/theme/nevo_alpina_theme.dart`. Documentar o ponto de entrada e exportar os fundamentos e o tema já implementados em `lib/features/design_system/design_system.dart`, conforme o [contrato público](contracts/design-system.md#entrada-e-escopo). O encadeamento de ajustes entre regiões entra em T017.
- [X] T008 Validar o catálogo de referência, a resolução parcial e a leitura do tema padrão em `test/features/design_system/presentation/foundations/nevo_alpina_foundations_test.dart` e `test/features/design_system/presentation/theme/nevo_alpina_theme_defaults_test.dart`. Cobrir os nove estilos, tamanhos e efeitos de referência, independência de ação e foco, herança de atributos ausentes e combinação de preferências acessíveis.

**Marco verificável** — Importar fundamentos e tema pela entrada pública, inspecionar os valores e executar T008 em isolamento. A biblioteca já fornece uma base de aparência para os três grupos de controles.

**Verificação local das fases 1 e 2 em 2026-12-21** — Flutter 3.50.2 e Dart 3.14.2. A resolução com `flutter pub get --enforce-lockfile`, a formatação dos dez arquivos Dart e o `flutter analyze --no-pub` passaram. Os 14 cenários de T008 passaram pelo ponto de entrada público. A suíte completa com `flutter test --no-pub --coverage` passou nos 206 testes e cobriu as 99 linhas instrumentadas do módulo.

O `dart doc --validate-links` gerou a referência dos 13 tipos públicos atuais. Os 66 destinos de links internos conferidos no módulo existem. Os quatro avisos do gerador referem-se a `lib/infrastructure/preferences_window_channel_macos.impl..dart`. Para manter a dependência exclusiva do SDK, a implementação e o teste da tipografia limitam a exceção de obsolescência de `flutter/material.dart` à importação de `Typography`.

## Fase 3 — US1 · Usar fundamentos e componentes do catálogo (P1, primeiro incremento)

**Objetivo** — Entregar oito famílias controladas pelo consumidor, com as 60 combinações de FR-005 e a interação de FR-008 e FR-011.

**Teste independente** — Montar as instâncias de cada grupo em um host de widget, com o tema claro e entradas controladas. Aplicar os estímulos de FR-005 e verificar aparência, foco, valor e callbacks. As amostras em layout confirmam a passagem de US1 para o consumo em US4.

### Contratos por grupo

- [X] T009 [P] [US1] Especificar em `test/features/design_system/presentation/components/nevo_alpina_actions_and_status_test.dart` os casos de botão, navegação e indicador de estado (11 + 8 + 4). Incluir largura e bloqueio em espera, foco separado de seleção e sinal visual e semântico de andamento para sucesso. Verificar uma atualização semântica por transição relevante e repetir a leitura no macOS em T030.
- [X] T010 [P] [US1] Especificar em `test/features/design_system/presentation/components/nevo_alpina_fields_and_select_test.dart` os casos de campo e seletor (8 + 6). Exercitar foco e erro simultâneos, consulta com texto longo, edição, seleção indisponível, lista vazia ou toda bloqueada, Escape e retorno do foco.
- [X] T011 [P] [US1] Especificar em `test/features/design_system/presentation/components/nevo_alpina_value_controls_test.dart` os casos de interruptor, amostra de cor e ajuste deslizante (10 + 8 + 5). Exercitar clique, Espaço, ponteiro, arraste ou setas conforme o controle, nome e marca de seleção, unidade e faixa fixa.

### Implementação por grupo

- [X] T012 [P] [US1] Implementar `NevoAlpinaButton`, `NevoAlpinaNavigationItem` e `NevoAlpinaStatusIndicator` em `lib/features/design_system/presentation/components/nevo_alpina_button.dart`, `lib/features/design_system/presentation/components/nevo_alpina_navigation_item.dart` e `lib/features/design_system/presentation/components/nevo_alpina_status_indicator.dart`. Aplicar o tema e os ajustes por instância, a largura de espera, as intenções de ativação e a região semântica estável de feedback. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Estado de controle.variante da família`, `Estado de controle.disponibilidade`, `Estado de controle.seleção`, `Estado de controle.foco`, `Estado de controle.realce momentâneo`, `Estado de controle.pressão`, `Estado de controle.tom`, `Apresentação de feedback.tom`, `Apresentação de feedback.rótulo` e `Apresentação de feedback.mensagem`.
- [X] T013 [P] [US1] Implementar `NevoAlpinaTextField`, `NevoAlpinaOption<T>` e `NevoAlpinaSelect<T>` em `lib/features/design_system/presentation/components/nevo_alpina_text_field.dart` e `lib/features/design_system/presentation/components/nevo_alpina_select.dart`. Aplicar o tema e os ajustes por instância, preservar controlador e foco e usar `MenuAnchor` e `MenuItemButton` com seleção controlada. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Estado de controle.valor`, `Estado de controle.seleção`, `Estado de controle.modo de edição`, `Estado de controle.disponibilidade`, `Estado de controle.erro`, `Estado de controle.foco`, `Opção de escolha.identidade estável`, `Opção de escolha.rótulo` e `Opção de escolha.disponibilidade`.
- [X] T014 [P] [US1] Implementar `NevoAlpinaSwitch`, `NevoAlpinaSwatch` e `NevoAlpinaSlider` em `lib/features/design_system/presentation/components/nevo_alpina_switch.dart`, `lib/features/design_system/presentation/components/nevo_alpina_swatch.dart` e `lib/features/design_system/presentation/components/nevo_alpina_slider.dart`. Aplicar o tema e os ajustes por instância, realce e seleção independentes, intenção controlada por família e leitura formatada do valor. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Estado de controle.valor`, `Estado de controle.seleção`, `Estado de controle.disponibilidade`, `Opção de escolha.preenchimento opcional`, `Faixa de ajuste.mínimo`, `Faixa de ajuste.máximo`, `Faixa de ajuste.valor`, `Faixa de ajuste.unidade`, `Faixa de ajuste.divisão opcional` e `Faixa de ajuste.formatação`.
- [X] T015 [US1] Exportar os controles por grupo em `lib/features/design_system/design_system.dart` à medida que T012, T013 e T014 ficarem prontos. Integrar as exportações em série e executar T009, T010 e T011 respectivamente logo após cada integração pelo ponto de entrada público. Conferir as combinações de FR-005 previstas em SC-002.

**Marco verificável** — Os três grupos passam os testes isolados de suas 60 combinações. Os contrastes e os anúncios do ambiente nativo são consolidados no aceite.

## Fase 4 — US2 · Personalizar a aparência de uma tela (P1)

**Objetivo** — Completar FR-004, aplicando ajustes gerais, regionais e por instância sem reiniciar interações.

**Teste independente** — Montar um botão e um campo da biblioteca em dois ramos irmãos e em um escopo aninhado. Alterar e remover cor, tipografia e espaçamento com texto selecionado e foco ativo. Verificar o ramo irmão, a precedência por atributo e o contador de ações.

- [X] T016 [P] [US2] Especificar precedência e restauração em `test/features/design_system/presentation/theme/nevo_alpina_theme_scope_test.dart`. Cobrir ajuste geral, duas regiões e uma instância, remoção parcial e integral, e preservação da edição, seleção, espera e foco sem disparo de ação. Usar botão e campo públicos de T012 e T013 quando forem exportados em T015.
- [X] T017 [US2] Completar a sobreposição parcial entre escopos gerais e regionais em `lib/features/design_system/presentation/theme/nevo_alpina_theme.dart`, reaproveitando a aplicação por atributo de T006 e os estilos de instância dos controles. Manter estáveis as subárvores e recursos de interação. Aplicar as regras de [data-model.md](data-model.md#resolução-de-valores) a `Tema efetivo.cores`, `Tema efetivo.tipografia`, `Tema efetivo.espaçamento` e aos demais grupos tipados de T006. Executar T016 assim que botão e campo estiverem disponíveis.

**Marco verificável** — Alterar o tema em uma região e revertê-lo sem alterar o tema do ramo irmão nem os valores e interações ativos. Cobre SC-004.

**Verificação local das fases 3 e 4 em 2026-12-21** — Os testes de widget exercitaram as 60 combinações de FR-005 pela entrada pública. T009 cobre botão, navegação e indicador (11 + 8 + 4), T010 cobre campo e seletor (8 + 6) e T011 cobre interruptor, amostra e slider (10 + 8 + 5). T016 verificou a precedência entre tema geral, regiões e instância e a restauração dos valores herdados com foco, edição, seleção e espera preservados. Para restaurar a herança, mantenha `NevoAlpinaTheme.region` montado e retire seus `overrides`.

Passaram a formatação dos 23 arquivos Dart, `flutter analyze --no-pub`, os 40 testes do módulo e os 232 da suíte completa com `flutter test --no-pub --coverage`. O relatório local registrou 687 de 687 linhas instrumentadas do módulo. O Dartdoc apresentou os 24 tipos exportados e a verificação encontrou os 187 destinos de links internos. Os quatro avisos em `preferences_window_channel_macos.impl..dart` persistem fora do módulo. A biblioteca continua restrita ao SDK, com exceções locais para a importação obsoleta de Material. A verificação das atualizações semânticas ocorreu na árvore do Flutter. O aceite de contraste composto e a leitura pelo VoiceOver seguem em T028 e T030.

## Fase 5 — US3 · Reutilizar composições com conteúdo próprio (P2)

**Objetivo** — Entregar os seis padrões de FR-006 com conteúdo, estados e intenções fornecidos conforme FR-011. Aplicar foco, adaptabilidade e contraste de FR-008 a FR-010 onde pertinentes.

**Teste independente** — Montar cada composição diretamente pela biblioteca, em dois conjuntos distintos de entradas. Percorrer as ações e conferir estados, teclado, semântica e resolução visual em espaço reduzido.

### Contratos por grupo

- [X] T018 [P] [US3] Especificar em `test/features/design_system/presentation/compositions/nevo_alpina_color_palette_test.dart` a seleção por Tab e setas, ordem, indisponibilidade, ausência explícita de cor e preenchimento transparente. Usar duas paletas com dados diferentes.
- [X] T019 [P] [US3] Especificar em `test/features/design_system/presentation/compositions/nevo_alpina_control_layouts_test.dart` dois conjuntos para cada ajuste, barra de ações e grupo de controles. Cobrir extremos, unidade e indicação de bloqueio, progresso que vira falha, ação secundária opcional, reorganização e preservação de valores e ordem de foco.
- [X] T020 [P] [US3] Especificar em `test/features/design_system/presentation/compositions/nevo_alpina_feedback_and_preview_test.dart` dois conjuntos para diálogo e prévia. Testar Escape, ação de fechar, Tab e Shift+Tab, tema vivo, retorno de foco e desmontagem da âncora, além de fundo a zero e total, leitura passiva e passagem de ponteiro. Validar o anúncio nativo no aceite T030.

### Implementação por grupo

- [X] T021 [P] [US3] Implementar `NevoAlpinaColorPalette<T>` e `NevoAlpinaColorOption<T>` em `lib/features/design_system/presentation/compositions/nevo_alpina_color_palette.dart`, reutilizando a apresentação de Swatch com `RadioGroup` e `RawRadio` para navegação de grupo. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Opção de escolha.identidade estável`, `Opção de escolha.rótulo`, `Opção de escolha.disponibilidade`, `Opção de escolha.preenchimento opcional` e `Estado de controle.seleção`.
- [X] T022 [P] [US3] Implementar `NevoAlpinaAdjustment`, `NevoAlpinaActionBar` e `NevoAlpinaControlGroup` em `lib/features/design_system/presentation/compositions/nevo_alpina_adjustment.dart`, `lib/features/design_system/presentation/compositions/nevo_alpina_action_bar.dart` e `lib/features/design_system/presentation/compositions/nevo_alpina_control_group.dart`. Reutilizar os controles e o feedback, com arranjo adaptável e preservação de valores e ordem de foco. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Faixa de ajuste.mínimo`, `Faixa de ajuste.máximo`, `Faixa de ajuste.valor`, `Faixa de ajuste.unidade`, `Faixa de ajuste.divisão opcional`, `Faixa de ajuste.explicação de indisponibilidade`, `Apresentação de feedback.tom`, `Apresentação de feedback.mensagem`, `Composição.arranjo de controles e indicadores`, `Composição.entradas` e `Composição.ações`.
- [X] T023 [P] [US3] Implementar `NevoAlpinaFeedbackDialog` e `NevoAlpinaContentPreview` em `lib/features/design_system/presentation/compositions/nevo_alpina_feedback_dialog.dart` e `lib/features/design_system/presentation/compositions/nevo_alpina_content_preview.dart`. Aplicar o [contrato modal e de tema vivo](contracts/design-system.md#composições), o descarte de recursos próprios e a interação passiva da prévia. Campos regidos por [data-model.md](data-model.md#entidades-e-relações) — `Apresentação de feedback.título`, `Apresentação de feedback.mensagem`, `Apresentação de feedback.orientação`, `Apresentação de feedback.ação`, `Apresentação de feedback.destino de foco`, `Composição.conteúdo pronto`, `Composição.cor de fundo` e `Composição.opacidade de fundo`.
- [X] T024 [US3] Exportar cada grupo de composições concluído em `lib/features/design_system/design_system.dart`, serializando edições da entrada pública. Executar T018–T020 por grupo e confirmar as verificações dos seis padrões e suas duas entradas por padrão.

**Marco verificável** — Os seis padrões funcionam isoladamente com entradas diferentes, completando SC-002.

**Verificação local da fase 5** — A análise estática e os 12 testes de T018–T020 passaram. A suíte dirigida cobriu 275 de 276 linhas instrumentadas das composições. Os testes confirmam a navegação da paleta, a reorganização dos controles, a preservação de foco no diálogo e a leitura passiva da prévia. A rota modal do SDK exclui o fundo da árvore semântica e recebe as atualizações de tema da âncora. A leitura com VoiceOver segue prevista em T030.

A suíte completa teve 242 testes aprovados e duas falhas em T010. Os testes esperam que o seletor preserve a confirmação externa após a interação, enquanto a edição local atual usa seleção interna. A revisão do contrato está registrada no [documento de evolução](follow-up.md).

## Fase 6 — US4 · Usar a biblioteca de forma independente (P2)

**Objetivo** — Demonstrar o consumo da biblioteca, entregar o inventário rastreável e tornar a API consultável. Cobre FR-001, FR-007, FR-009, FR-011, FR-012 e FR-013.

**Teste independente** — Abrir **Controles** e **Composições** no host isolado do quickstart. Verificar as oito famílias, os seis padrões, a mesma paleta com conteúdos diferentes e o acesso pelo ponto de entrada público. Consultar o destino dos itens do catálogo e conferir a referência da API gerada em T029.

- [X] T025 [P] [US4] Especificar em `test/features/design_system/presentation/nevo_alpina_sample_screens_test.dart` SC-003 e SC-005. Parametrizar as duas telas por 984 × 688 e 480 × 320, 100% e 150% de texto, `pt-BR` e `en-US`. Conferir presença das famílias e composições representativas, reuso da paleta, foco, semântica, teclado e rolagem até as ações.
- [X] T026 [US4] Implementar em `example/design_system/main.dart` **Controles** e **Composições**, com layouts do [protótipo](design.md), dados fictícios e interações locais. Consumir o ponto de entrada público, reutilizar a paleta nas duas com dados diferentes e permitir entradas de teste dos dois idiomas. Reorganizar os grupos e manter a ação focada alcançável por rolagem. Executar T025.
- [X] T027 [P] [US4] Registrar em `DESIGN-SYSTEM.md` o destino dos 123 tokens, 27 estilos de cor, 11 estilos tipográficos e 17 referências herdadas. Cruzar a implementação com as variantes e composições do catálogo, justificar ajustes e identificar os itens do produto para SC-001. Vincular o [contrato de consumo](contracts/design-system.md) e as amostras para orientar consulta por família.

**Marco verificável** — As duas amostras consomem a biblioteca no host isolado. O inventário permite localizar fundamentos, estados, composições e referências do produto.

## Fase 7 — Validação transversal e aceite

- [X] T028 Verificar FR-010 e SC-006 em `test/features/design_system/presentation/nevo_alpina_accessibility_test.dart`. Usar pares das superfícies renderizadas e compostas, incluindo alfa, e simular contraste aumentado, transparência reduzida e movimento reduzido. Conferir contraste de texto e sinais funcionais, foco, limites e identificação de seleção, erro e progresso.
- [X] T029 Formatar o Dart em `lib/features/design_system/`, `example/design_system/` e `test/features/design_system/` e executar análise estática, suíte isolada e suíte completa com cobertura conforme `specs/009-design-system/quickstart.md`. Gerar a referência com `dart doc` e conferir a cobertura e os links da API pública conforme FR-013 e SC-007. Registrar os resultados e verificar a exigência de CI e de cobertura de código de regras de negócio da constituição antes do merge.
- [ ] T030 Executar o host macOS temporário de `specs/009-design-system/quickstart.md` com `example/design_system/main.dart`. Verificar teclado e VoiceOver, a contenção e o retorno de foco do alerta, os anúncios por transição e os estados representativos de cada tela. Registrar o resultado e eventuais lacunas de plataforma.
- [X] T031 Revisar o diff de `lib/features/design_system/`, `example/design_system/` e `test/features/design_system/` contra `specs/009-design-system/spec.md` e `specs/009-design-system/contracts/design-system.md`. Conferir fronteira SDK, responsabilidade pelos recursos e evidências de SC-001 a SC-007. Consolidar resultados e pendências de aceite em `specs/009-design-system/tasks.md`.

### Evidência das fases 6 e 7

- **Amostras e estado** — Os oito testes da matriz T025 percorrem as duas telas a 984 × 688 e 480 × 320, com texto a 100% e 150% e dados em português e inglês. O teste confirma acesso à ação final por teclado, rolagem, fechamento do alerta e retorno do foco. Switch, Slider, Swatch, Select e a paleta atualizam o próprio valor e notificam o consumidor. O ajuste usa o estado do Slider. Reconstruções preservam o valor local e mudanças externas sincronizam sem emitir callback.
- **Verificação local** — Flutter 3.50.2, Dart 3.14.2, macOS 26.7.3 e Xcode 27.2. Formatação e análise estática passaram. Passaram 66 testes do design system e 258 da suíte completa. A cobertura local foi de 1.041/1.043 linhas instrumentadas da biblioteca e 815/877 (92,9%) nos arquivos de domínio instrumentados, acima do mínimo de 80%. O repositório oferece `tools/quality-gate.sh`. A execução de CI antes do merge continua exigida pela constituição.
- **Documentação** — O Dartdoc gerou os 31 tipos exportados e a conferência local passou pelos 268 destinos internos. Permanecem quatro avisos de links em `preferences_window_channel_macos.impl..dart`, fora do módulo.
- **T030 parcial** — A aplicação temporária do quickstart compilou e rodou no macOS. Foram conferidas as duas telas, papéis de botão, rádio, slider e switch na árvore nativa, abertura do alerta, Tab e Shift+Tab no diálogo, fechamento por Escape e Enter e retorno ao acionador. O Flutter registrou falhas intermitentes de atualização da árvore nativa e a ferramenta exibiu o campo editável sem rótulo. A captura de áudio indisponível impediu confirmar os anúncios pelo VoiceOver, e a matriz de janela compacta foi verificada somente em testes de widget. O aceite nativo integral segue pendente.

## Dependências e paralelismo

Um grupo está concluído quando sua API pública está documentada no código e exportada, e sua suíte dirigida passa. Casos de teste de grupos diferentes podem ser escritos em paralelo. T015 e T024 integram cada grupo assim que estiver implementado, em série no arquivo de exportações. Isso permite validar um grupo enquanto os demais ainda estão em construção.

| Entrega | Depende de | Execução em paralelo |
| --- | --- | --- |
| Fundamentos e tema inicial | T001 → T002–T005 → T006 → T007 → T008 | T002, T003, T004 e T005 atuam em arquivos distintos. |
| US1 · Ações e estados | T008 → T009 → T012 → exportação do grupo em T015 | Pode avançar com os grupos de campos e de controles de valor. |
| US1 · Campos e seleção | T008 → T010 → T013 → exportação do grupo em T015 | Pode avançar com os grupos de ações e de controles de valor. |
| US1 · Controles de valor | T008 → T011 → T014 → exportação do grupo em T015 | Pode avançar com os grupos de ações e de campos. |
| US2 · Tema geral e regional | T008 → T016 → T017. Executar T016 com T012 e T013 exportados. | A preparação de T016 pode avançar com os contratos de US1. T017 modifica o escopo de tema em arquivo próprio. |
| US3 · Paleta | T015 e T017 → T018 → T021 → exportação do grupo em T024 | T021, T022 e T023 atuam em arquivos distintos. |
| US3 · Ajustes e grupos | T015 e T017 → T019 → T022 → exportação do grupo em T024 | Pode avançar com a paleta e o grupo de feedback e prévia. |
| US3 · Feedback e prévia | T015 e T017 → T020 → T023 → exportação do grupo em T024 | Pode avançar com a paleta e o grupo de ajustes. |
| US4 · Consumo e inventário | T024 → T025 → T026. T024 → T027. | T027 pode avançar com a construção e os testes das amostras. |
| Aceite | T025–T027 → T028 → T029 → T030 → T031 | Consolidar a evidência depois da revisão automatizada e nativa. |

### Como dividir o trabalho

- **US1** — Uma pessoa assume T009 e T012, outra T010 e T013 e outra T011 e T014. Uma pessoa integra cada grupo em T015 e roda a suíte correspondente assim que o grupo estiver disponível.
- **US2** — Escrever T016 enquanto os grupos de US1 avançam. Após T016, T017 pode prosseguir no escopo de tema. Executar a suíte com botão e campo exportados em T015.
- **US3** — Trabalhar nas duplas T018/T021, T019/T022 e T020/T023. Integrar os resultados em T024 e validar cada grupo com dois conjuntos de entradas por composição.
- **US4** — T027 pode avançar em paralelo com T025 e T026. A revisão das amostras usa o inventário concluído e o host temporário do quickstart.

## Estratégia incremental

1. Fechar T001–T008 e inspecionar os valores reais do tema antes de usar os fundamentos em widgets.
2. Validar um primeiro grupo de controles assim que ele for exportado. O **MVP técnico** reúne o tema claro e as oito famílias testáveis da US1. A precedência regional da US2 completa a personalização da base.
3. Integrar as seis composições por grupo e verificar as entradas e os comportamentos de cada uma.
4. Usar as duas amostras e o inventário para revisar a biblioteca pronta. Consolidar a cobertura parametrizada, o contraste e o aceite de teclado e VoiceOver antes da entrega da 009.
