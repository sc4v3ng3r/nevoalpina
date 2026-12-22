# Modelo de apresentação — Biblioteca Névoa alpina

O modelo descreve valores em memória. O consumidor possui os dados e as transições do produto. A biblioteca compõe estilos, renderiza o estado recebido e emite intenções de interação. [Especificação](spec.md) · [Contrato de consumo](contracts/design-system.md)

## Entidades e relações

| Entidade | Campos ou relações | Invariantes |
| --- | --- | --- |
| Fundamento | Definição com nome, grupo e valor. Um papel semântico pode apontar para uma primitiva. | O padrão mantém a correspondência do catálogo. Cada papel pode receber valor próprio ainda que compartilhe a mesma primitiva inicial. |
| Escala tipográfica | Família, fallbacks e estilos `display`, `title`, `heading`, `label`, `action`, `body`, `status`, `help` e `caption`. Cada estilo tem corpo, peso, entrelinha e entreletras. | Valem os nove estilos do catálogo de interface. A ampliação é aplicada pelo ambiente de texto uma vez. Família e fallback independem da medição do estilo. |
| Tema efetivo | Valores tipados dos grupos de cores, tipografia, espaçamento, tamanhos, formas, bordas, elevação, opacidade e ícones. | O tema claro fornece padrão completo. Uma personalização parcial descreve papéis fornecidos e herda os demais. A combinação produz um valor efetivo sem alterar seus antecessores. |
| Preferências de acessibilidade | Indicações de contraste aumentado, transparência reduzida e movimento reduzido recebidas do ambiente e do host. | Um pedido de acessibilidade ativo em qualquer fonte é preservado. As escolhas visuais mantêm foco, identificação de limites e informação de progresso. |
| Estado de controle | Variante da família, entrada de valor ou seleção e estado local quando aplicável, modo de edição, disponibilidade, erro ou tom conforme o componente. Foco, realce momentâneo e pressão são estados de interação. | Erro e seleção persistem quando coexistem com foco. Um controle indisponível ou em espera ignora novas ativações. O foco por si só não altera o valor ou dispara a ação. |
| Opção de escolha | Identidade estável, rótulo e disponibilidade. A opção de cor também contém um preenchimento opcional. | Identidades únicas por grupo. Seleção nula indica ausência de escolha, uma opção com identidade e sem preenchimento indica escolha explícita de ausência de cor, e uma cor de alfa zero segue sendo cor. Rótulos não servem como identidade. |
| Faixa de ajuste | Mínimo, máximo, valor, unidade, divisão opcional e explicação de indisponibilidade. | Limites e valor finitos com mínimo menor ou igual ao máximo e valor dentro da faixa. Limites iguais apresentam um valor fixo sem emitir intenção. O valor fica legível em consulta e quando o ajuste está bloqueado. Formatação e limites vêm do consumidor. |
| Apresentação de feedback | Tom, rótulo e mensagem opcionais conforme o componente. O alerta acrescenta título, orientação, ação e destino de foco. | As mensagens são fornecidas pelo consumidor. Tom e texto representam o estado de modo conjunto. Símbolos decorativos ficam fora do anúncio. |
| Composição | Arranjo de controles e indicadores com entradas e ações fornecidas. A prévia recebe conteúdo pronto, cor e opacidade de fundo independentes. | O arranjo conserva a ordem de leitura e foco na reorganização. Opacidade é finita entre zero e um e afeta somente o fundo. A prévia fica fora da navegação de foco e da interação de ponteiro. |

## Resolução de valores

Cada atributo segue a precedência **instância → região mais próxima que fornece o atributo → tema geral → padrão claro**. Um ajuste vazio equivale à herança integral. Escopos parciais encadeados conservam os papéis herdados. Alterações visuais preservam a identidade dos widgets, as edições e controladores de texto, a seleção, o estado de espera e os nós de foco.

O inventário liga as primitivas e os aliases existentes às definições de implementação ou às referências do produto, com justificativa para cada ajuste. Os valores de referência permanecem no [catálogo](../../DESIGN-SYSTEM.md#catálogo-de-tokens) e no [mapa de estilos](../../DESIGN.md#overview).

## Transições e efeitos observáveis

| Situação | Evento | Efeito |
| --- | --- | --- |
| Botão disponível | Ativação válida | Emite uma intenção. Se o consumidor indicar espera, mantém a largura reservada, sinaliza espera e bloqueia novas ativações até receber disponibilidade. |
| Texto em edição | Erro, consulta ou troca de tema | Mantém o texto, o erro quando fornecido, e a seleção de edição ao trocar de tema. A consulta permite ler e copiar o valor. A edição válida ocorre pelo controlador recebido. |
| Seletor com lista aberta | Seta, confirmação ou Escape | Realça opções navegáveis. Confirmação atualiza a seleção local e emite a identidade escolhida. Escape restaura foco no acionador disponível sem emitir seleção. Uma opção anterior indisponível continua apresentada. Se nenhuma opção estiver habilitada, a seleção atual continua apresentada e o controle impede nova escolha. |
| Paleta em foco | Tab, setas ou ativação | Tab atravessa o grupo em uma parada quando há opções habilitadas. Setas percorrem as opções disponíveis na ordem recebida. A intenção de seleção mantém distinta a opção explícita de ausência. |
| Indicador passivo | Mudança relevante de tom ou mensagem | Atualiza uma região semântica estável. Reconstrução sem alteração na apresentação não dispara novo anúncio. |
| Alerta fechado | Solicitação de abertura | Entra em foco modal, focaliza a ação inicial e apresenta o conteúdo semântico uma vez por abertura. |
| Alerta aberto | Escape ou ação | Emite a intenção de fechamento. Quando fechado, restaura foco no acionador se ainda montado e focável, ou no destino fornecido quando disponível. |
| Controles e composições | Espaço reduzido ou texto ampliado | Reorganizam ou expandem linhas preservando a ordem. O host de amostra fornece a rolagem vertical e revela o controle focado quando necessário. |

Os recursos de foco, menu e sobreposição criados pela biblioteca pertencem ao widget que os usa e são descartados com ele. Controladores e nós fornecidos pelo consumidor continuam sob responsabilidade do consumidor. Trocar o tema não reinicia uma interação em andamento. A biblioteca recebe diretamente a disponibilidade, o feedback e a superfície de prévia atuais.
