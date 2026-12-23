# Névoa alpina

**[Português](README.md)** · English

Névoa alpina is a visual component library for Flutter applications on macOS.
It was created as a study object and as a foundation for **Subtitle
Generator**, a desktop simultaneous-transcription app, covering the menu bar,
preferences, and subtitles.

> Library under review. The light theme is the current implementation;
> dark theme, macOS validation patterns, and some compositions from the
> reference sheet are still evolving.
>
> At this stage, this DS is not intended to be a production-ready,
> framework-agnostic design system or a proposal for new visual and behavioral
> trends. It is contextual, specific to Subtitle Generator, and also intended
> as a study of foundations, components, and accessibility.

## System vision

The DS is organized into four levels:

1. **Foundations** — semantic color, text, metrics, and effects.
2. **Components** — independent controls, states, and accessible actions.
3. **Compositions** — groups and patterns that solve complete flows.
4. **Accessibility** — keyboard, VoiceOver, contrast, motion, and large text.

The library uses the Flutter SDK and `flutter_svg` only for icon rendering.
Components do not depend on an external UI library and can be adopted by a
Flutter application that already has its own `MaterialApp`.

## Installation

While the package is under local development, add it to the consuming
application's `pubspec.yaml` with a path dependency:

```yaml
dependencies:
  git: 
    url: https://github.com/sc4v3ng3r/nevoalpina.git
    ref: main
```

Then run:

```bash
flutter pub get
```

## Quick start

The theme is provided by `NevoAlpinaTheme`. The current implementation starts
with the light theme:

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
              label: 'Confirm',
              onPressed: () {},
            ),
          ),
        ),
      ),
    ),
  );
}
```

The theme can cover the entire app or a smaller region:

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

Overrides are inherited and can be applied only to the subtree that needs
them. Unspecified values continue to come from the ancestor theme.

## Foundations

### Colors

Colors are consumed through semantic roles rather than paint names. This
allows a surface or state to change without spreading hardcoded values through
the application.

![Névoa alpina color and caption palette](docs/images/colors.png)

| Role | Use |
| --- | --- |
| `surfacePanel` | Main window or panel background |
| `surfaceGroup` | Background of a control group |
| `surfaceField` | Editable field or selector |
| `surfaceDisabled` | Unavailable control |
| `surfaceHover` / `surfacePressed` | Pointer and pressed interaction |
| `textPrimary` / `textSecondary` | Primary and supporting content |
| `textInverse` | Text on a filled action |
| `borderControl` / `borderDivider` | Control boundary and separation |
| `actionPrimary` / `actionHover` / `actionPressed` | Primary action states |
| `focusRing` | External keyboard-focus marker |
| `feedbackSuccess` / `feedbackWarning` / `feedbackError` / `feedbackInfo` | Informational states |

The caption palette uses `white`, `black`, `gray`, `red`, `orange`, `yellow`,
`green`, `blue`, `purple`, and `brown`. The user chooses the reading color;
the DS does not assume that one color works for every video.

### Typography

The light theme resolves styles against the platform system font. Sizes are
expressed in px with zero letter spacing.

![Névoa alpina typography scale](docs/images/typography.png)

| Role | Size / line | Weight |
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

Text should respect the application's `TextScaler`. The DS does not lock
text to an absolute height when the user enlarges the font.

### Space, shape, and effects

The base rhythm is 4 px:

| Token | Value |
| --- | ---: |
| `spacingMicro` | 4 px |
| `spacingCompact` | 8 px |
| `spacingControl` | 12 px |
| `spacingGroup` | 16 px |
| `spacingSection` | 24 px |
| `spacingPanel` | 32 px |

Reference radii are `field` 8 px, `navigation` 12 px, `group` 16 px,
`dialog` 20 px, and `round` infinite. Control borders are 1 px; visible
keyboard focus uses 2 px.

Elevation is applied by intent:

| Role | Y offset / blur |
| --- | --- |
| `control` | 2 / 4 |
| `dialog` | 9 / 24 |
| `menu` | 10 / 24 |

Surfaces can use 97% panel opacity and 81% group opacity. When Reduce
Transparency is active, the interface should use opaque surfaces.

## Components

Components receive the theme through the widget tree and preserve internal
state when the owner does not send a new selection.

![Component variants and states](docs/images/components.png)

| Component | Responsibility |
| --- | --- |
| `NevoAlpinaButton` | Primary or secondary action, with loading and disabled states |
| `NevoAlpinaTextField` | Text entry, help, unit, error, and read-only value |
| `NevoAlpinaSelect<T>` | Confirmed menu choice, with value separated from label |
| `NevoAlpinaSwitch` | Binary state with focus, hover, pressed, and disabled states |
| `NevoAlpinaNavigationItem` | Common or selected destination |
| `NevoAlpinaSwatch` | Color sample and selection mark |
| `NevoAlpinaSlider` | Continuous or divided adjustment, with value and unit |
| `NevoAlpinaStatusIndicator` | Passive state: neutral, progress, success, or error |
| `NevoAlpinaIcon` | Visual icon with optional semantics |

Components support the states shown in the reference sheet:

- rest;
- hover;
- pressed;
- focus;
- disabled;
- selected or active value;
- loading, error, or query state when applicable.

A visual state must not change content position. Active controls retain the
same dimensions in every state.

## Compositions

Compositions provide building blocks for preferences and complete flows:

| Composition | Use |
| --- | --- |
| `NevoAlpinaControlGroup` | Groups labels and controls into a section |
| `NevoAlpinaOptionContentRow` | Associates an option with content or a description |
| `NevoAlpinaActionBar` | Actions, draft state, and confirmation |
| `NevoAlpinaColorPalette<T>` | Color palette with selection and label |
| `NevoAlpinaSliderAdjustment` | Label, slider, value, and unit |
| `NevoAlpinaFeedbackDialog` | Recovery, reason, and close action |
| `NevoAlpinaContentPreview` | Content preview with background and opacity |

These blocks address reference-sheet patterns such as `CaptionPalette`,
`CaptionAdjustment`, `ActionBar`, `ConnectionGroup`, `AuthAlert`, and
`CaptionPreview`. Specific flows can combine the components and compositions
above without copying internal styles.

## Accessibility

Controls are designed to work with keyboard and VoiceOver:

- `Tab` follows the reading order.
- `Space` activates switches and actions.
- `Enter` activates actions where supported.
- `Escape` cancels menus and dismisses dialogs.
- focus uses a 2 px ring;
- semantic names announce value, unit, and state;
- regular text should maintain 4.5:1 contrast;
- essential signals should maintain 3:1 contrast;
- transparency, motion, and contrast can be adapted.

Host accessibility preferences can be supplied to the theme:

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

Host preferences are combined with `MediaQuery` signals. The system should
also preserve focus when closing a dialog and keep a scrollable column in
windows smaller than 480 x 320 px.

## Reference app

The `example/` directory contains an isolated host with control, composition,
and state screens. To run it:

```bash
cd example
flutter run -d macos
```

The host allows the system to be reviewed without coupling the library to the
production app.

## Current status and limits

- the DS is a contextual study object for Subtitle Generator;
- it is not a production-ready, framework-agnostic DS or a proposal for new
  visual/behavioral trends;
- light theme implemented;
- components and composition blocks available through the public export;
- local overrides for color, metrics, effects, and typography;
- high contrast, reduced transparency, and reduced motion preferences;
- dark theme is not available as a cataloged theme;
- keyboard, VoiceOver, contrast, and resize validation on macOS must be
  recorded per release;
- connection and authentication patterns can be composed but do not yet have
  dedicated APIs.

## Quality

Run the package tests and static analysis:

```bash
flutter test
flutter analyze
```

Widget tests cover visual states, interaction, semantics, value synchronization,
and component focus behavior.

## Reference sheet

The complete Penpot sheet is available as PDF:

- [Névoa alpina · design system](docs/névoa-alpina-ds.pdf)

It includes the system presentation, foundations, components, compositions,
macOS appearance, and accessibility criteria. The images in this README were
extracted from the same reference.

## License

See `LICENSE`.
