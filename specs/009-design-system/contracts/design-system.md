# Contrato de consumo — Biblioteca Névoa alpina

## Entrada e escopo

Consumidores, amostras e testes importam `package:subtitle_generator/features/design_system/design_system.dart`. Os tipos públicos próprios usam o prefixo `NevoAlpina`. O ponto de entrada exporta o tema, os fundamentos, as opções e os widgets de consumo. A biblioteca opera com um host Flutter que fornece as estruturas padrão de direção do texto, acessibilidade, foco e Material para os controles correspondentes, e `Overlay` para lista e alerta.

| Interface | Responsabilidade |
| --- | --- |
| `NevoAlpinaThemeData` | Valores efetivos dos fundamentos. O tema claro pode ser usado e inspecionado com a configuração inicial ou personalizado. |
| `NevoAlpinaThemeOverrides` | Conjunto parcial e tipado de atributos por papel. Papéis ausentes herdam o valor anterior. Atributos de tipografia incluem família e fallback independentes. |
| `NevoAlpinaTheme` | Aplica ajustes gerais ou regionais a uma subárvore. `NevoAlpinaTheme.of(context)` obtém o tema completo do escopo e usa o tema claro padrão se não houver escopo. |
| `NevoAlpinaAccessibilityPreferences` | Configuração opcional de contraste aumentado, transparência reduzida e movimento reduzido recebida do host. Combina-se com os sinais equivalentes do Flutter quando disponíveis. |

Os estilos de instância aceitam ajustes parciais para os papéis que a instância consome. A resolução segue precedência por atributo, da instância ao padrão claro, e mantém as identidades e os valores de interação. Uma composição aplica seu tema de instância aos próprios elementos internos e às partes pertencentes à composição. O conteúdo arbitrário do consumidor pode ler os valores disponíveis no escopo. [Modelo de apresentação](../data-model.md) · [Pesquisa da resolução de tema](../research.md#tema-e-personalização)

## Controles e indicadores

| Exportação | Entradas significativas | Comportamento público |
| --- | --- | --- |
| `NevoAlpinaButton` | Rótulo, hierarquia primária ou secundária, ação, disponibilidade e espera. | Sinaliza a intenção uma vez por ativação válida por teclado ou ponteiro. Em espera conserva a largura e bloqueia repetição. |
| `NevoAlpinaTextField` | Rótulo, `TextEditingController`, modo editável, consulta ou indisponível, ajuda, erro e unidade opcionais. | Expõe a edição por meio do controlador recebido. Preserva texto, seleção e natureza do foco em alterações de estilo. Na consulta o texto continua acessível. |
| `NevoAlpinaSelect<T>` | Rótulo, opções `NevoAlpinaOption<T>` com identidade, rótulo e disponibilidade, opção selecionada opcional, modo, ajuda e callback de seleção. | A âncora exibe a seleção atual, incluindo uma seleção fornecida indisponível. O deslocamento do foco é provisório. Confirmação atualiza a seleção e emite o valor de uma opção habilitada, Escape cancela e restaura o foco. Em consulta e com lista vazia ou toda indisponível, mantém o valor atual e impede nova escolha. Exibe a orientação de indisponibilidade recebida. |
| `NevoAlpinaSwitch` | Rótulo, valor booleano, descrição opcional e callback de mudança. | Clique e Espaço emitem uma mudança por vez. Valor e posição da marca são atualizados na interação. |
| `NevoAlpinaNavigationItem` | Rótulo, ícone opcional, indicação de seleção e ação. | Exibe foco e seleção como sinais independentes. Emite intenção por ativação e conserva seleção durante a navegação por foco. |
| `NevoAlpinaSwatch` | Nome da amostra, preenchimento opcional, seleção, disponibilidade e ação. | Marca e nome identificam a escolha. Um preenchimento ausente pode ser usado para uma amostra explícita de ausência de cor. |
| `NevoAlpinaSlider` | Rótulo, valor, mínimo e máximo finitos, divisões opcionais, formatação ou unidade e callback de ajuste. | Atualiza o valor e comunica a mudança por clique, arraste e setas. O valor exposto a tecnologias assistivas inclui a unidade fornecida. |
| `NevoAlpinaStatusIndicator` | Tom neutro, em andamento, sucesso ou erro, rótulo e mensagem opcional. | Indicador passivo, com sinal visível e texto, que expõe transições relevantes por uma região semântica única. |

Switch, Slider, Swatch e Select mantêm o valor de interação no widget. A paleta mantém uma seleção única no grupo, e o ajuste delega o valor ao Slider. Uma interação válida atualiza a apresentação e notifica o consumidor. Reconstruir com a mesma entrada ou mudar o tema preserva o valor local. Um valor externo diferente sincroniza a apresentação sem callback. Use uma nova chave para reiniciar com a mesma entrada. A edição do campo usa o controlador fornecido. Disponibilidade e regras de negócio continuam sob responsabilidade do consumidor. Quando não há callback acionável, o controle usa a apresentação indisponível conforme sua família. A consulta é um modo próprio, com valor legível. Espera, foco, seleção, pressão e erro seguem a aparência e as combinações de referência. Controles expõem nome, estado, valor, erro e disponibilidade aplicáveis, sem duplicar o anúncio de ícones decorativos. Controladores e nós de foco recebidos não são descartados pela biblioteca. [Catálogo de estados](../../../DESIGN-SYSTEM.md#componentes-e-estados-de-interação)

## Composições

| Exportação | Entradas significativas | Comportamento público |
| --- | --- | --- |
| `NevoAlpinaColorPalette<T>` | Rótulo, opções ordenadas `NevoAlpinaColorOption<T>`, seleção opcional, ajuda e callback de seleção. | Uma parada de Tab por grupo quando há opção disponível. Setas seguem a ordem recebida, pulam indisponíveis e identificam a seleção com marca e nome. Uma opção sem cor tem identidade própria. |
| `NevoAlpinaAdjustment` | Rótulo, valor, faixa, unidade, motivo opcional de bloqueio e callback de ajuste. | Compõe controle e valor legível. Conserva valor e unidade durante o bloqueio. |
| `NevoAlpinaActionBar` | Dados de ação principal, ação secundária opcional e feedback recebido. | Organiza ações e feedback em ordem estável. Ao reorganizar em espaço reduzido mantém a sequência de leitura e foco. A disponibilidade e a espera são entradas. |
| `NevoAlpinaControlGroup` | Rótulo opcional, controles ou linhas, estado e ações fornecidos pelo consumidor. | Agrupa elementos com alinhamento e separação e mantém acessível o valor em consulta. |
| `NevoAlpinaFeedbackDialog` | Âncora estável, estado de abertura, título, mensagem, orientação opcional, rótulo de ação, callback de fechamento, nó do acionador e destino alternativo quando disponíveis. | Abre uma sobreposição modal com tema vivo, focaliza a ação e expõe o conteúdo semântico uma vez por abertura. Escape e ação seguem a mesma transição de fechamento. Devolve foco ao acionador montado e focável ou ao destino indicado quando disponível. |
| `NevoAlpinaContentPreview` | Conteúdo pronto, cor e opacidade de fundo. | Mostra somente a apresentação fornecida. Opacidade modifica apenas o fundo. O conteúdo continua disponível para leitura sem receber foco nem ação de ponteiro. |

As opções têm identidade estável única por grupo e texto descritivo. Seleção ausente, opção explícita sem cor e cor transparente são três representações distintas. Um intervalo finito com limites iguais apresenta o valor único como fixo e bloqueia a emissão de intenções. Faixa invertida, limites ou valor não finitos e valor fora da faixa são erros de uso do contrato. Em consulta ou bloqueio, conservar o valor fornecido.

O alerta usa `RawDialogRoute` com a barreira modal e a travessia fechada do SDK. A âncora repassa as mudanças do tema resolvido enquanto o diálogo está aberto. A barreira impede interação com o fundo e o exclui da leitura semântica. O diálogo identifica sua superfície modal. Tab e Shift+Tab permanecem no alerta enquanto aberto. O consumidor aceita a intenção de fechamento alterando o estado de abertura. O disparo é único por abertura e a restauração ocorre após a saída do overlay. Quando a âncora sai da árvore, a biblioteca descarta os recursos próprios e restaura o foco somente se houver destino fornecido ainda anexado e focável. [RawDialogRoute](https://api.flutter.dev/flutter/widgets/RawDialogRoute-class.html) · [ModalBarrier](https://api.flutter.dev/flutter/widgets/ModalBarrier-class.html) · [FocusScopeNode](https://api.flutter.dev/flutter/widgets/FocusScopeNode/FocusScopeNode.html)

## Documentação da API

O ponto de entrada, as declarações exportadas e seus membros públicos próprios de consumo recebem comentários `///` junto às definições. Documentar a finalidade e, conforme o contrato de cada símbolo, entradas, valores padrão, estados e efeitos dos callbacks. Usar referências como `[NevoAlpinaTheme]` quando o símbolo estiver em escopo. [Comentários de documentação do Dart](https://dart.dev/language/comments#documentation-comments) · [Effective Dart — documentação](https://dart.dev/effective-dart/documentation)

## Compatibilidade e validação

- **FR-001, FR-002, FR-003, FR-004 e FR-007** são verificáveis pelo ponto de entrada, pela correspondência documentada dos fundamentos e pela precedência por atributo, incluindo mudanças de tema durante interação.
- **FR-005, FR-006, FR-008, FR-009 e FR-010** são verificáveis pelas combinações de estado, entradas controladas, contraste composto, semântica e interação por teclado e ponteiro. Dado um texto longo em janela reduzida, a ação focada permanece alcançável pela rolagem do host.
- **FR-011 e FR-012** são verificáveis pelas duas amostras isoladas. Controles usa as oito famílias e Composições cobre os seis padrões. Ambas incluem a paleta com conteúdo distinto e consomem a mesma interface. A [validação](../quickstart.md) detalha os cenários e resultados esperados.
- **FR-013** é verificado pela geração da referência com `dart doc` e pela conferência da cobertura e dos links entre símbolos em SC-007. [Roteiro da documentação da API](../quickstart.md#documentação-da-api)
