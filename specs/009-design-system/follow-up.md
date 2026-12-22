# Evolução da API Névoa alpina

A integração com o tema Material está registrada para uma feature posterior. A gestão de estado dos controles foi incorporada às fases 6 e 7 da feature 009.

## Estado entregue em 009

Switch, Slider, Swatch, Select e a paleta atualizam seu estado antes de notificar o consumidor. Reconstruções com as mesmas entradas preservam a interação. Mudanças externas de valor sincronizam o estado sem emitir callbacks. O ajuste usa o estado do Slider. A paleta mantém somente um identificador selecionado e conserva a navegação por teclado.

Os TODOs de rótulos opcionais, estilos e indicador de estado continuam como referências para a revisão da API.

## Tema Flutter

- Fornecer uma API que derive um `ThemeData` utilizável em `MaterialApp.theme` e em um `Theme` regional, com mapeamento documentado de cores, tipografia, formas e estilos dos controles Material.
- Definir a coexistência entre os escopos Material e Névoa alpina para evitar configuração duplicada. Priorizar propriedades de aparência e interação oferecidas pelos temas do SDK e definir separadamente os comportamentos que exigem widgets próprios.
- Testar componentes Material sem wrappers em uma aplicação de teste. Cobrir mudanças do tema claro, sobreposição regional, foco, estados desabilitados e o efeito de configurações de acessibilidade.
