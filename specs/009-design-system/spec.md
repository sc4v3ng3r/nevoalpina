# Feature Specification: Design system reutilizável Névoa alpina

**Feature Branch** — `feature/009-design-system`

**Created** — 2026-12-21

**Status** — Draft

**Input** — Entregar os fundamentos e componentes de Névoa alpina como uma biblioteca interna reutilizável e personalizável, com duas telas de amostra simples para demonstrar instâncias organizadas em layout. A adoção em aplicativos fica para demandas futuras.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Usar fundamentos e componentes do catálogo (Priority: P1)

Como pessoa que cria telas, quero combinar controles e indicadores com conteúdo e ações próprios para obter uma interface consistente sem reconstruir seus estilos.

**Why this priority** — Os fundamentos e controles compartilhados dão à equipe um ponto de partida para qualquer nova tela.

**Independent Test** — Exibir as oito famílias em grupos na amostra de controles, com conteúdo fictício. Comparar a aparência padrão com o catálogo e verificar a matriz de estados com instâncias isoladas.

**Acceptance Scenarios**

1. **Given** a amostra de controles com instâncias das oito famílias, **When** é exibida com o tema padrão, **Then** os grupos seguem uma ordem visual legível e as instâncias assumem a aparência clara documentada com os rótulos, valores e ações fornecidos.
2. **Given** dois botões com ações distintas, **When** o consumidor sinaliza espera para um deles, **Then** esse botão conserva a largura e bloqueia novas ativações e o outro continua disponível.
3. **Given** um campo com erro e uma lista com uma opção indisponível selecionada, **When** a pessoa foca o campo, passa para consulta e cancela a lista com Escape, **Then** foco e erro são distinguíveis, o campo em consulta preserva seu valor e a seleção anterior permanece.
4. **Given** um indicador passivo com a mensagem fornecida pelo consumidor, **When** a apresentação muda de andamento para sucesso, **Then** o texto e o símbolo distinguem o novo estado e a mudança é anunciada uma vez.

### User Story 2 - Personalizar a aparência de uma tela (Priority: P1)

Como pessoa responsável pela identidade visual, quero alterar o tema geral, o tema de uma região ou a aparência de uma instância para aplicar uma identidade própria aos mesmos componentes.

**Why this priority** — Os mesmos componentes devem servir a interfaces com aparências diferentes, inclusive em uma futura extração da biblioteca.

**Independent Test** — Exibir instâncias equivalentes em duas regiões de teste. Aplicar mudanças parciais de cor de ação, tipografia e espaçamento a uma região e variar o estilo de um único botão.

**Acceptance Scenarios**

1. **Given** duas regiões com o tema padrão, **When** uma região recebe uma nova cor de ação junto com ajustes de tipografia e espaçamento, **Then** seus componentes refletem os papéis alterados e a outra região conserva a aparência inicial.
2. **Given** um botão personalizado em uma região com tema próprio, **When** o tema geral muda, **Then** cada atributo usa a definição mais próxima e o ajuste da instância tem precedência.
3. **Given** um campo com edição, seleção e foco ativos, **When** o ajuste da região é removido, **Then** a aparência herdada retorna e a pessoa conserva os dados, a seleção e o foco. Nenhuma ação é disparada pela mudança visual.

### User Story 3 - Reutilizar composições com conteúdo próprio (Priority: P2)

Como pessoa que cria interfaces, quero reutilizar os arranjos visuais de Preferências com conteúdo e estados próprios para aproveitar suas regras de apresentação e interação.

**Why this priority** — Composições reaproveitam layout, acessibilidade e feedback. Cada aplicativo fornece o comportamento que essas interfaces representam.

**Independent Test** — Percorrer os seis padrões na amostra de composições. Variar as entradas de cada padrão em testes isolados para conferir que a apresentação responde aos dados fornecidos.

**Acceptance Scenarios**

1. **Given** dois grupos com opções de cor e ordens diferentes, **When** o consumidor fornece a opção de ausência apenas a um grupo e a pessoa navega com Tab e setas, **Then** cada grupo mantém uma parada de Tab, respeita a ordem recebida e representa seleção e ausência distintas.
2. **Given** um ajuste com valor, faixa, unidade e motivo de indisponibilidade fornecidos, **When** a pessoa ajusta o valor até um extremo e o consumidor bloqueia a edição, **Then** o valor exibido fica dentro da faixa e permanece legível com a unidade e a orientação.
3. **Given** um grupo de informações com controles e uma barra de ações, **When** o consumidor troca a mensagem de progresso por uma falha e libera nova tentativa, **Then** o grupo preserva seus valores e a barra exibe os estados e as ações fornecidos nas posições previstas.
4. **Given** um alerta aberto com mensagem e destino de foco fornecidos, **When** a pessoa o fecha por Escape ou pela ação apresentada, **Then** o foco retorna ao acionador disponível ou ao destino indicado. O anúncio do alerta ocorre uma vez por abertura.
5. **Given** uma prévia com conteúdo pronto, **When** o consumidor muda a opacidade de seu fundo entre zero e total, **Then** a aparência do conteúdo permanece independente e a prévia passiva não recebe foco nem intercepta o ponteiro.

### User Story 4 - Usar a biblioteca de forma independente (Priority: P2)

Como pessoa que mantém a aplicação, quero descobrir os componentes por um ponto de acesso documentado e verificar seu funcionamento isoladamente para preparar a extração futura.

**Why this priority** — A fronteira da biblioteca deve ser demonstrável desde a primeira entrega, enquanto ela vive no repositório do app.

**Independent Test** — Abrir as duas telas de amostra com dados fictícios e interações locais. Verificar o consumo pelo ponto de entrada público e gerar a referência da API a partir do código.

**Acceptance Scenarios**

1. **Given** as duas telas de amostra com dados fictícios, **When** a pessoa revisora as abre e interage com os controles, **Then** encontra instâncias da biblioteca organizadas por finalidade, interage com cada uma localmente e reconhece ao menos uma composição reutilizada com conteúdo diferente nas duas telas.
2. **Given** o catálogo original, **When** a pessoa revisora consulta o inventário de entrega, **Then** consegue identificar os fundamentos e estados implementados, os padrões generalizados e as referências de produto, com justificativa para cada exclusão ou ajuste.
3. **Given** o ponto de acesso documentado da biblioteca, **When** a equipe revisa as dependências das duas amostras, **Then** ambas usam os fundamentos e componentes da biblioteca de forma independente dos modelos, serviços, ativos de marca e integrações nativas do Subtitle Generator.
4. **Given** a biblioteca e seu ponto de entrada público, **When** a equipe gera a referência da API, **Then** consegue consultar as declarações exportadas e o comportamento dos membros públicos usados no consumo.

### Edge Cases

- Foco sobre seleção ou erro mantém ambos os sinais. A saída do foco preserva a seleção.
- Rótulos, valores e mensagens longos podem ocupar múltiplas linhas. O conteúdo completo segue acessível em edição e em consulta.
- Opção ausente, escolha explícita de ausência de cor e cor com opacidade zero são situações distintas. A escolha preservada muda quando uma opção habilitada é confirmada ou quando o consumidor fornece uma seleção externa diferente.
- Lista vazia ou composta apenas de opções indisponíveis impede seleção e mostra a orientação recebida, quando houver.
- Em largura reduzida e com texto ampliado, rótulos e paletas podem quebrar linha preservando ordem visual, alvos, foco visível e acesso às ações por rolagem.
- Alteração de tema ou reconstrução visual durante uma operação preserva o estado informado e evita repetições de ações e anúncios.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001** — O design system DEVE ser consumível dentro do repositório pelo seu ponto de acesso documentado. Os tipos públicos próprios da biblioteca devem usar o prefixo `NevoAlpina`. Um consumidor deve conseguir usar fundamentos, temas, controles e composições em uma interface isolada, com conteúdo e ações próprios.
- **FR-002** — O tema claro padrão DEVE preservar os fundamentos compartilháveis do catálogo e os vínculos entre eles, incluindo cores, papéis semânticos, tipografia, espaçamento, tamanhos, formas, bordas, elevação, opacidade e dimensões de ícones. Papéis diferentes que partilham um valor inicial, como ação e foco, devem admitir customização independente.
- **FR-003** — A biblioteca DEVE fornecer os estilos tipográficos de interface `Display`, `Title`, `Heading`, `Label`, `Action`, `Body`, `Status`, `Help` e `Caption`, preservando os corpos, pesos, entrelinhas e entreletras documentados. O tema permite escolher a família tipográfica. `Menu` e `Subtitle` são estilos de referência para os usos do aplicativo.
- **FR-004** — Cada atributo visual DEVE adotar a definição aplicável na ordem instância, região mais próxima que define o atributo, tema geral e padrão da biblioteca. Alterar ou retirar a personalização deve preservar valores, seleção, foco e ações.
- **FR-005** — As oito famílias DEVEM cobrir as 60 combinações do [catálogo de estados](../../DESIGN-SYSTEM.md#componentes-e-estados-de-interação). As variantes listadas são a cobertura mínima. As quatro apresentações de `ConnectionStatus` devem ser oferecidas como estados visuais genéricos.

| Referência no catálogo | Combinações | Comportamento observável |
| --- | ---: | --- |
| Button | 11 | Primário e secundário em repouso, sob ponteiro, pressionado, com foco e desabilitado. Primário também em espera, bloqueando repetição. |
| TextField | 8 | Os cinco estados comuns do botão, vazio, erro e consulta. Aceita texto, rótulo, ajuda, erro e unidade fornecidos quando aplicáveis. |
| Select | 6 | Os cinco estados comuns e consulta. Abre, percorre, seleciona e cancela preservando a seleção anterior, inclusive quando indisponível. |
| Switch | 10 | Ligado e desligado nos cinco estados comuns. Clique e Espaço acionam uma mudança por vez. A posição identifica o valor. |
| NavigationItem | 8 | Selecionado ou não em repouso, sob ponteiro, pressionado e com foco. Mover o foco não aciona outro item. |
| Swatch | 8 | Com e sem seleção em repouso, sob ponteiro, pressionado e com foco. Marca contrastante e nome identificam a escolha. |
| Slider | 5 | Cinco estados comuns. Aceita clique, arraste e setas dentro da faixa fornecida. |
| ConnectionStatus | 4 | Apresentações neutra, de andamento, de sucesso e de erro. Cada uma recebe rótulo e usa sinal passivo próprio. Anuncia transições relevantes. |

- **FR-006** — A biblioteca DEVE permitir reproduzir os seis [padrões visuais de Preferências](../../DESIGN-SYSTEM.md#composições-de-preferências) com conteúdo e estados escolhidos pelo consumidor. As descrições abaixo definem capacidades verificáveis e deixam os nomes públicos para o planejamento.

| Referência no catálogo | Capacidade reutilizável |
| --- | --- |
| CaptionPalette | Grupo de escolha única com amostras, rótulo, nome selecionado, ordem fornecida e opção explícita de ausência quando fornecida. Uma parada de Tab por grupo. |
| CaptionAdjustment | Linha de ajuste com rótulo, faixa, valor, unidade e motivo de bloqueio fornecidos. Conserva o valor na apresentação bloqueada. |
| ActionBar | Agrupa ação principal, ação secundária opcional e feedback fornecido. Mantém a ordem de leitura e de foco ao reorganizar em espaço reduzido. |
| ConnectionGroup | Superfície que agrupa linhas de controles, estado e ações fornecidos, mantendo alinhamento, separação e leitura em consulta. |
| AuthAlert | Diálogo de feedback com título, mensagem, orientação e ação fornecidos. Gerencia foco inicial, fechamento por Escape e retorno ao destino indicado. |
| CaptionPreview | Superfície passiva para apresentar conteúdo recebido, com aparência e opacidade de fundo independentes. |

- **FR-007** — O catálogo de entrega DEVE registrar o destino de cada item inventariado nas referências, com paridade ou ajuste visual justificado para os itens reutilizáveis. Materiais e estados nativos, os 17 itens herdados de menu e marca, a paleta de legendas e as decisões de fluxo devem constar como referências de produto.
- **FR-008** — Controles interativos DEVEM aceitar teclado e ponteiro, seguir a ordem visual e exibir foco de referência de 2 px perceptível junto de erro ou seleção. Devem comunicar nome, função, disponibilidade, valor, unidade e erro quando aplicáveis. O conteúdo deve ser compreensível sem depender só de cor ou movimento. Símbolos decorativos não devem duplicar anúncios.
- **FR-009** — As duas amostras DEVEM acomodar 984 × 688 e 480 × 320 a 100% e 150% de tamanho de texto. A verificação usa rótulos e mensagens de teste em português e inglês. As alturas de referência para botão, campo e linha são 36, 34 e 48 px, com crescimento permitido. Com conteúdo longo, a rolagem deve revelar o controle focado e alcançar as ações.
- **FR-010** — O tema padrão DEVE atingir contraste mínimo de 4,5:1 para texto comum e 3:1 para sinais funcionais, medido nas superfícies de referência compostas. Divisores decorativos requerem outro sinal para identificar um limite interativo. Quando receber preferências de contraste aumentado, transparência reduzida ou movimento reduzido, a interface deve preservar foco, limites e progresso com os sinais adequados.
- **FR-011** — A biblioteca DEVE emitir intenções de interação e representar disponibilidade, mensagens e resultados fornecidos pelo consumidor. Switch, Slider, Swatch, Select e a paleta DEVEM atualizar seu estado local ao aceitar uma interação e notificar o consumidor uma vez por mudança. Entradas externas diferentes sincronizam o estado sem notificar. O aplicativo é dono dos padrões e faixas do produto, validação de credenciais, autenticação, captura, persistência, transição de sessões, seleção de conteúdo da prévia e segmentação, escala e temporização de legendas.
- **FR-012** — A equipe DEVE poder consultar por família os fundamentos, variantes, estados, opções de personalização e exemplos de uso. A entrega inclui duas telas de amostra com instâncias da biblioteca organizadas por finalidade. **Controles** apresenta as oito famílias e **Composições** apresenta os seis padrões. As duas mostram ao menos uma composição em comum com conteúdo diferente. Cada tela usa dados fictícios e interações limitadas ao comportamento das instâncias exibidas.
- **FR-013** — A biblioteca DEVE documentar no código as declarações exportadas e os membros públicos próprios que compõem sua API de consumo, incluindo os componentes e as composições. Usar comentários `///` compatíveis com `dart doc` para descrever a finalidade e, quando aplicável, entradas, estados e callbacks. [Comentários de documentação do Dart](https://dart.dev/language/comments#documentation-comments)

### Restrições de escopo

- A entrega inicial é uma feature interna implementada exclusivamente em Flutter e Dart, com fronteira própria e dependências limitadas ao SDK. Sua interface de consumo deve ser adequada à futura extração de pacote.
- A entrega se limita à biblioteca e às duas telas de amostra para inspeção de seus elementos. As amostras exibem estados representativos. A matriz completa de variantes e os cenários de personalização são verificados com entradas controladas em testes isolados.
- Janelas, materiais e menus nativos, permissões e ativos do sistema operacional pertencem à aplicação e à sua infraestrutura.
- A adoção por uma aplicação consumidora, a migração das telas existentes, a atualização dos protótipos do produto, o tema escuro completo, o aceite integrado no macOS e a criação ou publicação de pacote são demandas futuras.

### Key Entities

- **Token** — Valor visual ou papel nomeado que pode referenciar outro valor.
- **Tema** — Conjunto de definições visuais aplicável à interface ou a uma região.
- **Componente** — Controle ou indicador reutilizável com conteúdo, variantes e estados de apresentação.
- **Composição** — Arranjo de componentes que compartilham relações de leitura, foco e ação.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001** — O inventário registra o destino dos 123 tokens, 27 estilos de cor, 11 estilos tipográficos e 17 referências herdadas registrados no catálogo, incluindo justificativas para ajustes e itens de produto. Todas as definições reutilizáveis têm uma correspondência documentada.
- **SC-002** — A verificação isolada cobre 60 de 60 combinações das oito famílias e 6 de 6 padrões visuais. Cada padrão é verificado com dois conjuntos distintos de entradas controladas.
- **SC-003** — Nas duas telas de amostra, a pessoa revisora encontra instâncias das oito famílias em **Controles**, dos seis padrões em **Composições** e de ao menos uma composição com dados fictícios diferentes nas duas. Ambas usam a biblioteca pelo ponto de acesso documentado e têm zero dependências dos serviços, modelos, ativos de marca e integrações nativas do Subtitle Generator.
- **SC-004** — Mudar e retirar cor, tipografia e espaçamento em uma região de teste resulta em zero alterações fora da região, zero perdas de edição, seleção ou foco e zero ações involuntárias.
- **SC-005** — Nas duas amostras, em 984 × 688 e 480 × 320, a 100% e 150% e com conteúdo de teste em português e inglês, todas as ações habilitadas são alcançáveis por teclado. O foco está visível, os controles mantêm seus nomes e estados acessíveis, e cada grupo de escolha de cor tem uma parada de Tab.
- **SC-006** — Todos os pares de texto comum e sinais funcionais avaliados nas superfícies previstas atendem aos limites de FR-010. A pessoa revisora distingue seleção, foco, erro e andamento usando sinais adicionais à cor.
- **SC-007** — A referência gerada contém documentação de 100% das declarações exportadas e dos membros públicos próprios da API de consumo, incluindo as oito famílias e as seis composições. As referências entre símbolos da biblioteca são resolvidas sem links quebrados.

## Assumptions

- [DESIGN-SYSTEM.md](../../DESIGN-SYSTEM.md#fronteira-da-biblioteca) orienta os fundamentos e registra as decisões de revisão. [DESIGN.md](../../DESIGN.md#overview) preserva o mapa de estilos e variantes do Penpot. [FLUTTER-HANDOFF.md](../../FLUTTER-HANDOFF.md#contratos-de-apresentação) orienta a apresentação e a adaptação. Os fluxos do handoff documentam o produto. O [protótipo das amostras](design.md) orienta a organização dos layouts.
- O azul de hover permanece `#0E56BA`. O dourado `#CA8B0C` orienta a revisão do aviso e tem cerca de 2,91:1 sobre branco. O planejamento deve escolher e registrar uma aplicação que atenda ao contraste do papel funcional.
- Os nove estilos de interface compõem a escala tipográfica reutilizável. As referências `Menu` e `Subtitle` permanecem rastreadas no inventário. A família final e suas alternativas serão avaliadas no planejamento.
- Os nomes e o agrupamento das duas amostras foram escolhidos a partir do catálogo. Os layouts podem se reorganizar conforme o espaço disponível, preservando a ordem de leitura e de foco.
