# Quickstart — Validação da biblioteca Névoa alpina

Execute este guia a partir da raiz do repositório, após implementar a biblioteca, as amostras e os casos previstos. Use o Flutter definido pelo lockfile e macOS 14.2 ou superior com Xcode para a etapa nativa. Os testes usam entradas em memória. Consulte o [plano](plan.md), o [contrato de consumo](contracts/design-system.md) e o [modelo de apresentação](data-model.md).

## 1. Verificar a biblioteca

```sh
flutter pub get --enforce-lockfile
dart format --output=none --set-exit-if-changed lib/features/design_system example/design_system test/features/design_system
flutter analyze
flutter test test/features/design_system
```

Espere análise e testes sem falhas. Use os seguintes resultados para verificar o aceite e documentar a evidência. Os testes usam `SCENARIO`, `GIVEN`, `WHEN` e `THEN` e recebem o ID da tarefa correspondente no detalhamento em `tasks.md`.

| Critério | O que verificar | Resultado esperado |
| --- | --- | --- |
| SC-001 · Inventário | Conferir a correspondência no [catálogo](../../DESIGN-SYSTEM.md). Comparar com os fundamentos da biblioteca, as definições de estado e as referências mantidas para o produto. | Os 123 tokens, 27 estilos de cor, 11 tipográficos e 17 itens herdados têm destino identificável e justificativa quando ajustados ou reservados ao produto. |
| SC-002 · Variantes e composições | Usar os estados reais de teclado, ponteiro e atualização de entradas para percorrer as 60 combinações. Montar cada composição com dois conjuntos de entradas distintos. | As oito famílias preservam seus contratos. Os seis padrões reagem a rótulos, valores, ações e estados fornecidos. A espera bloqueia nova ativação, Escape cancela a seleção sem trocar o valor e o alerta devolve o foco. |
| SC-003 · Consumo | Montar as duas amostras a partir do ponto de entrada público e revisar os imports do módulo e das amostras. Executar o host isolado abaixo. | **Controles** mostra as oito famílias. **Composições** mostra os seis padrões. A paleta aparece nas duas com dados distintos. O host funciona com apenas Flutter e os fontes copiados da biblioteca e das amostras. |
| SC-004 · Tema | Montar dois escopos irmãos e um escopo interno. Aplicar e retirar cor de ação, tipografia e espaçamento em um ramo, com ajuste em uma instância e campo com edição, seleção e foco ativos. | A precedência é por atributo. O ramo irmão, a seleção, os dados e o foco são preservados. O contador de ações permanece igual. |
| SC-005 · Layout e acesso | Exercitar cada tela em 984 × 688 e 480 × 320 pontos lógicos, a 100% e 150% de texto, com entradas `pt-BR` e `en-US`. São 8 combinações por tela. Percorrer Tab e Shift+Tab até o fim e acionar por teclado. | Sem estouro de layout. A rolagem revela o foco, as ações habilitadas são alcançáveis e os controles expõem nome, papel, valor e estado aplicável. Cada paleta ocupa uma parada de Tab e usa setas internamente. |
| SC-006 · Contraste e sinais | Medir os pares do tema padrão nas superfícies renderizadas, incluindo resultado de camadas com alfa. Fornecer contraste aumentado, transparência reduzida e movimento reduzido ao ambiente de teste. | Texto comum ≥ 4,5∶1 e sinais funcionais ≥ 3∶1. Foco, seleção, erro e andamento seguem distinguíveis por outros sinais. Progresso permanece legível com movimento reduzido. |
| SC-007 · Referência da API | Gerar a documentação e comparar a página da biblioteca com as declarações exportadas e os membros públicos próprios de consumo. | 100% da API pública de consumo está documentada. Os tipos próprios aparecem com o prefixo `NevoAlpina` e as referências entre símbolos resolvem corretamente. |

Para verificar as 60 combinações, derive os casos da tabela de FR-005 e associe cada caso à interação ou entrada que o produz. Inclua avisos e progresso sem anúncio repetido para o mesmo estado, foco junto de erro e seleção, consulta com valor longo e listas sem opções disponíveis. Para medir contraste, use as superfícies e os papéis da [pesquisa](research.md). [Testes de acessibilidade Flutter](https://docs.flutter.dev/ui/accessibility/accessibility-testing)

### Documentação da API

Após resolver as dependências e executar a análise, gere a referência em um diretório temporário. [Comando `dart doc`](https://dart.dev/tools/dart-doc)

```sh
(
  set -e
  nevo_alpina_docs_root="$(mktemp -d "${TMPDIR:-/tmp}/nevo-alpina-docs.XXXXXX")"
  dart doc --validate-links --output="$nevo_alpina_docs_root" .
  printf '%s\n' "$nevo_alpina_docs_root/index.html"
)
```

Na referência gerada, localize a página do ponto de entrada `lib/features/design_system/design_system.dart`. Compare os resumos das oito famílias, das seis composições e dos demais símbolos exportados com os comentários `///` no código. Inclua construtores, métodos e propriedades próprios usados no consumo. Registre o resultado da geração e resolva avisos de referências quebradas atribuíveis ao módulo. [Contrato da documentação](contracts/design-system.md#documentação-da-api)

## 2. Abrir as amostras no macOS

Verifique a interação nativa em um host temporário com o Runner padrão do SDK. O host usa o mesmo nome de pacote para resolver o import público das amostras. O identificador de bundle distinto permite identificar a janela de revisão. O manifesto temporário declara somente Flutter como dependência direta e habilita os ícones do SDK. [Flutter para desktop](https://docs.flutter.dev/platform-integration/desktop) · [Flutter CLI](https://docs.flutter.dev/reference/flutter-cli)

```sh
(
  set -e
  nevo_alpina_preview_root="$(mktemp -d "${TMPDIR:-/tmp}/nevo-alpina-preview.XXXXXX")"
  flutter create --empty --platforms=macos --project-name=subtitle_generator \
    --org=com.local.designsystem --no-pub "$nevo_alpina_preview_root"

  cat > "$nevo_alpina_preview_root/pubspec.yaml" <<'YAML'
name: subtitle_generator
publish_to: none
environment:
  sdk: ^3.14.2
dependencies:
  flutter:
    sdk: flutter
flutter:
  uses-material-design: true
YAML

  mkdir -p "$nevo_alpina_preview_root/lib/features" "$nevo_alpina_preview_root/example"
  cp -R lib/features/design_system "$nevo_alpina_preview_root/lib/features/"
  cp -R example/design_system "$nevo_alpina_preview_root/example/"
  cd "$nevo_alpina_preview_root"
  flutter run -d macos -t example/design_system/main.dart
)
```

A janela deve mostrar **Controles** e permitir abrir **Composições**. Percorra os controles com Tab, setas, Espaço e Escape. Com VoiceOver, verifique nomes, papéis, valores, disponibilidade e uma comunicação por transição relevante de andamento, erro ou abertura de alerta. Enquanto o alerta estiver aberto, Tab e Shift+Tab devem manter o foco dentro dele. Feche por Escape e pela ação apresentada e confirme o retorno do foco. Confira os estados representativos da paleta, a prévia passiva e as ações locais em janela ampla e compacta. As entradas de teste cobrem combinações de escala e idioma da matriz acima. [Tecnologias assistivas no Flutter](https://docs.flutter.dev/ui/accessibility/assistive-technologies)

## 3. Consolidar evidência antes do merge

```sh
flutter test --coverage
```

Registre as versões do SDK e do macOS, os resultados do catálogo, da matriz de variantes, de contraste, da referência da API e da revisão nativa, além de falhas ou lacunas observadas. A constituição exige CI com análise estática, testes aprovados e pelo menos 80% de cobertura de linha de código de regras de negócio. O resultado de cobertura do repositório continua aplicável. A cobertura dos estados visuais desta biblioteca tem a evidência própria de SC-002. [Constituição do projeto](../../.specify/memory/constitution.md)
