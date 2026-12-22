# 009 · Amostras da biblioteca Névoa alpina

**Pronto para revisão** · [Protótipo interativo local](prototype.html) · [Quadros editáveis no Penpot](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=e351d82d-bae7-8051-8009-218b23a29fb3) · [Especificação](spec.md)

As duas telas apresentam instâncias da biblioteca em layouts simples com dados fictícios. O HTML permite experimentar interações locais. No Penpot, os quadros Controles e Composições usam instâncias do catálogo e a navegação conecta as duas telas. O quadro Perfil · Padrão registra o estudo anterior.

## Controles

A navegação exemplifica NavigationItem. O grupo **Entradas** reúne TextField, Select e Switch. **Ajustes** usa Swatch e Slider. **Ações e estados** apresenta Button e os quatro estados passivos de ConnectionStatus. Use **Limpar nome** e **Restaurar valores** para exercitar alterações locais. A escolha **Cor de destaque** demonstra a composição CaptionPalette.

## Composições

- **Aparência** reúne CaptionPalette e CaptionAdjustment. Altere a cor ou a opacidade do fundo da prévia e observe que o texto permanece legível. A opção **Sem cor** retira o fundo sem alterar o valor do ajuste.
- **Detalhes do cartão** exemplifica ConnectionGroup com valores e estado fictícios. **Ver aviso** abre a composição AuthAlert. No HTML, **Fechar** e Escape devem devolver o foco ao acionador.
- **Prévia** apresenta CaptionPreview e ActionBar. As ações exercitam restauração e feedback local. A paleta aparece nas duas telas com rótulos e valores de exemplo.

## Layout e acessibilidade

O HTML usa duas colunas quando há espaço e empilha os grupos em uma coluna abaixo de 46 rem. O tema claro usa a superfície #F6F8FC, grupos brancos, tinta #192331, azul de ação #075FD0 e hover #0E56BA. A paleta e a prévia usam as mesmas amostras de fundo. O anel de foco tem 2 px e os nomes das amostras acompanham a indicação gráfica de seleção. Os controles do navegador dão suporte a Tab, setas na paleta e no ajuste, Espaço no interruptor e Escape no diálogo.

## Cobertura

| Referência | Onde revisar |
| --- | --- |
| FR-001, FR-012 e SC-003 | As duas amostras integram controles e composições em posições de uso diferentes. A implementação demonstra o consumo da biblioteca pelo ponto de acesso documentado. |
| FR-002 a FR-005 e SC-002 | O tema claro e uma amostra de cada família aparecem no protótipo. Os testes da biblioteca cobrem a resolução do tema e a matriz completa de 60 combinações. |
| FR-006 e FR-011 | As amostras exercitam os seis padrões com entradas fictícias e interações locais. |
| FR-007 e SC-001 | A página [Components no Penpot](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=1363cda7-1338-804d-8009-20c558d78585) e o [inventário](../../DESIGN-SYSTEM.md#fronteira-da-biblioteca) preservam as referências de origem. |
| FR-008 a FR-010 e SC-004 a SC-006 | O aceite da biblioteca inclui teclado, contraste, personalização, 984 × 688 e 480 × 320, texto a 100% e 150% e conteúdo em português e inglês. |

## Evidência de revisão

No Penpot, a inspeção dos três quadros confirmou as oito famílias, as seis composições e os vínculos de navegação, abertura e fechamento da sobreposição. Os quadros foram exportados para inspeção visual e os elementos estavam dentro dos limites da respectiva prancheta.

No HTML foram conferidos a sintaxe do JavaScript, os 25 identificadores, as referências dos rótulos e os grupos de escolha. O contraste calculado do texto da prévia é de 9,37∶1 com o fundo azul e 10,47∶1 com o verde em opacidade total.

No Chrome foram verificados a troca de tela, a limpeza e restauração do campo, Enter sem recarregar a página, a mudança de cor por seta, a mensagem de confirmação e o fechamento do aviso por Escape com retorno do foco ao acionador. A verificação com VoiceOver e a matriz de dimensões, escalas e idiomas do aceite em Flutter permanecem pendentes.
