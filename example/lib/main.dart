// Use only the Flutter SDK in the isolated host.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nevoalpina/nevo_alpina.dart';

void main() => runApp(const NevoAlpinaSampleApp());

/// Standalone host for the two design system samples.
class NevoAlpinaSampleApp extends StatelessWidget {
  const NevoAlpinaSampleApp({
    super.key,
    this.portuguese = true,
    this.textScaler,
  });

  final bool portuguese;
  final TextScaler? textScaler;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: textScaler),
      child: child!,
    ),
    home: NevoAlpinaTheme(
      data: NevoAlpinaThemeData.light(),
      child: _Samples(portuguese: portuguese),
    ),
  );
}

class _Samples extends StatefulWidget {
  const _Samples({required this.portuguese});
  final bool portuguese;

  @override
  State<_Samples> createState() => _SamplesState();
}

class _SamplesState extends State<_Samples> {
  final _name = TextEditingController(text: 'Ada');
  final _warning = FocusNode();
  final _controlsScroll = ScrollController();
  final _compositionsScroll = ScrollController();
  bool _compositions = false;
  bool _open = false;
  bool _saved = false;
  double _opacity = 0.6;
  String _color = 'blue';

  String _tr(String pt, String en) => widget.portuguese ? pt : en;

  @override
  void dispose() {
    _name.dispose();
    _warning.dispose();
    _controlsScroll.dispose();
    _compositionsScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = NevoAlpinaTheme.of(context);
    return Scaffold(
      backgroundColor: theme.colors[NevoAlpinaColorRole.surfacePanel],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Row(
                children: [
                  Expanded(
                    child: NevoAlpinaNavigationItem(
                      label: _tr('Controles', 'Controls'),
                      selected: !_compositions,
                      onPressed: () => setState(() => _compositions = false),
                    ),
                  ),
                  Expanded(
                    child: NevoAlpinaNavigationItem(
                      label: _tr('Composições', 'Compositions'),
                      selected: _compositions,
                      onPressed: () => setState(() => _compositions = true),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: ValueKey(_compositions),
                  controller: _compositions
                      ? _compositionsScroll
                      : _controlsScroll,
                  child: _compositions
                      ? _compositionGroups()
                      : _controlGroups(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _groups(List<Widget> children) => LayoutBuilder(
    builder: (context, bounds) {
      const gap = 16.0;
      final wide = bounds.maxWidth >= 736;
      final width = wide ? (bounds.maxWidth - gap) / 2 : bounds.maxWidth;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final child in children) SizedBox(width: width, child: child),
        ],
      );
    },
  );

  Widget _controlGroups() => _groups([
    NevoAlpinaControlGroup(
      label: _tr('Entradas', 'Inputs'),
      children: [
        NevoAlpinaTextField(label: _tr('Nome', 'Name'), controller: _name),
        NevoAlpinaSelect<int>(
          label: _tr('Formato', 'Format'),
          options: const [
            NevoAlpinaOption(value: 1, label: 'SRT'),
            NevoAlpinaOption(value: 2, label: 'WebVTT'),
          ],
          initialValue: const NevoAlpinaOption(value: 1, label: 'SRT'),
          onChanged: (_) {},
        ),
        NevoAlpinaSwitch(
          label: _tr('Exibir prévia', 'Show preview'),
          initialValue: true,
          onChanged: (_) {},
        ),
      ],
    ),
    NevoAlpinaControlGroup(
      label: _tr('Ajustes', 'Adjustments'),
      children: [
        NevoAlpinaSlider(
          label: _tr('Escala', 'Scale'),
          min: 50,
          max: 150,
          value: 100,
          divisions: 20,
          unit: '%',
          onChanged: (_) {},
        ),
        NevoAlpinaSwatch(
          label: _tr('Azul celeste', 'Sky blue'),
          selected: false,
          color: const Color(0xFF6FA8FF),
          onChanged: (_) {},
        ),
        NevoAlpinaColorPalette<String>(
          label: _tr('Cor de destaque', 'Accent color'),
          options: [
            NevoAlpinaColorOption(
              value: 'mint',
              label: _tr('Menta', 'Mint'),
              color: const Color(0xFF8ADAB2),
            ),
            NevoAlpinaColorOption(
              value: 'amber',
              label: _tr('Âmbar', 'Amber'),
              color: const Color(0xFFF5C259),
            ),
          ],
          selected: 'mint',
          onChanged: (_) {},
        ),
      ],
    ),
    NevoAlpinaControlGroup(
      label: _tr('Ações e estados', 'Actions and statuses'),
      children: [
        NevoAlpinaButton(
          label: _tr('Limpar nome', 'Clear name'),
          onPressed: _name.clear,
        ),
        NevoAlpinaStatusIndicator(
          tone: NevoAlpinaStatusTone.neutral,
          label: _tr('Disponível', 'Ready'),
        ),
        NevoAlpinaStatusIndicator(
          tone: NevoAlpinaStatusTone.inProgress,
          label: _tr('Em andamento', 'In progress'),
        ),
        NevoAlpinaStatusIndicator(
          tone: NevoAlpinaStatusTone.success,
          label: _tr('Concluído', 'Complete'),
        ),
        NevoAlpinaStatusIndicator(
          tone: NevoAlpinaStatusTone.error,
          label: _tr('Falha de exemplo', 'Sample failure'),
        ),
      ],
    ),
  ]);

  Widget _compositionGroups() => _groups([
    NevoAlpinaControlGroup(
      label: _tr('Aparência', 'Appearance'),
      children: [
        NevoAlpinaColorPalette<String>(
          label: _tr('Fundo da prévia', 'Preview background'),
          options: [
            NevoAlpinaColorOption(
              value: 'clear',
              label: _tr('Sem cor', 'No color'),
            ),
            NevoAlpinaColorOption(
              value: 'blue',
              label: _tr('Azul', 'Blue'),
              color: const Color(0xFFD6E6FF),
            ),
            NevoAlpinaColorOption(
              value: 'green',
              label: _tr('Verde', 'Green'),
              color: const Color(0xFFC0F0D6),
            ),
          ],
          selected: _color,
          onChanged: (value) => setState(() => _color = value),
        ),
        NevoAlpinaSliderAdjustment(
          label: _tr('Opacidade', 'Opacity'),
          min: 0,
          max: 1,
          value: _opacity,
          divisions: 10,
          format: (value) => (value * 100).round().toString(),
          unit: '%',
          onChanged: (value) => setState(() => _opacity = value),
        ),
      ],
    ),
    NevoAlpinaControlGroup(
      label: _tr('Detalhes do cartão', 'Card details'),
      children: [
        NevoAlpinaTextField(
          label: _tr('Nome do cartão', 'Card name'),
          controller: _name,
        ),
        NevoAlpinaFeedbackDialog(
          open: _open,
          title: _tr('Conexão indisponível', 'Connection unavailable'),
          message: _tr(
            'O serviço de demonstração está indisponível.',
            'The sample service is unavailable.',
          ),
          guidance: _tr(
            'Confira as configurações e tente novamente.',
            'Check your settings and try again.',
          ),
          actionLabel: _tr('Fechar', 'Close'),
          triggerFocusNode: _warning,
          onClose: () => setState(() => _open = false),
          child: NevoAlpinaButton(
            label: _tr('Ver aviso', 'View warning'),
            focusNode: _warning,
            onPressed: () => setState(() => _open = true),
          ),
        ),
      ],
    ),
    NevoAlpinaControlGroup(
      label: _tr('Prévia', 'Preview'),
      actions: NevoAlpinaActionBar(
        feedback: _saved
            ? NevoAlpinaStatusIndicator(
                tone: NevoAlpinaStatusTone.success,
                label: _tr('Prévia confirmada', 'Preview confirmed'),
              )
            : null,
        primaryAction: NevoAlpinaButton(
          label: _tr('Confirmar', 'Confirm'),
          onPressed: () => setState(() => _saved = true),
        ),
        secondaryAction: NevoAlpinaButton(
          label: _tr('Restaurar', 'Restore'),
          hierarchy: NevoAlpinaButtonHierarchy.secondary,
          onPressed: () => setState(() {
            _color = 'blue';
            _opacity = 0.6;
            _saved = false;
          }),
        ),
      ),
      children: [
        NevoAlpinaContentPreview(
          backgroundColor: switch (_color) {
            'blue' => const Color(0xFFD6E6FF),
            'green' => const Color(0xFFC0F0D6),
            _ => Colors.transparent,
          },
          backgroundOpacity: _opacity,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              _tr('Uma legenda de exemplo', 'A sample subtitle'),
              style: NevoAlpinaTheme.of(context)
                  .typography[NevoAlpinaTextRole.heading],
            ),
          ),
        ),
      ],
    ),
  ]);
}
