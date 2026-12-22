---
version: alpha
name: Subtitle Generator
description: "Névoa alpina para macOS. O painel #F6F8FC reúne linhas sobre grupos #FFFFFF. Inter de 400 a 700, sem ajuste de entreletra, combina títulos curtos e valores alinhados. O azul #075FD0 marca a ação principal e o foco. Divisores finos separam linhas, sombras curtas elevam botões arredondados e os campos usam raio de 8 px. O ritmo parte de 4 px e chega a 32 px nas margens internas de Preferências."

colors:
  menu-dark: "#1E222C"
  menu-online-dark: "#50D886"
  brand-start: "#72D9FF"
  brand-end: "#183CBC"
  caption-white: "#FFFFFF"
  caption-black: "#000000"
  caption-gray: "#777981"
  caption-red: "#DC4649"
  caption-orange: "#EE8541"
  caption-yellow: "#FFE234"
  caption-green: "#468650"
  caption-blue: "#3476CA"
  caption-purple: "#835DB2"
  caption-brown: "#926744"
  surface-backdrop: "#0B1C3A"
  surface-panel: "#F6F8FC"
  surface-group: "#FFFFFF"
  surface-field: "#FBFCFE"
  surface-disabled: "#E9EDF3"
  surface-hover: "#E7EFFC"
  surface-pressed: "#E1E9F7"
  text-primary: "#192331"
  text-secondary: "#515D70"
  text-inverse: "#FFFFFF"
  icon-default: "#515D70"
  border-divider: "#D6DBE4"
  border-control: "#687385"
  action-primary: "#075FD0"
  action-hover: "#0E56BA"
  action-pressed: "#124EAA"
  focus-ring: "#075FD0"
  selection-text: "#124EAA"
  feedback-success: "#146437"
  feedback-warning: "#805500"
  feedback-error: "#9C252D"
  feedback-info: "#124EAA"
  feedback-success-bg: "#E6F4EC"
  feedback-error-bg: "#FCE9E9"

typography:
  subtitle: { fontFamily: "Inter", fontSize: "36px", fontWeight: 600, lineHeight: "42px", letterSpacing: "0px" }
  display: { fontFamily: "Inter", fontSize: "32px", fontWeight: 700, lineHeight: "40px", letterSpacing: "0px" }
  title: { fontFamily: "Inter", fontSize: "21px", fontWeight: 700, lineHeight: "26px", letterSpacing: "0px" }
  menu: { fontFamily: "Inter", fontSize: "17px", fontWeight: 500, lineHeight: "21px", letterSpacing: "0px" }
  heading: { fontFamily: "Inter", fontSize: "16px", fontWeight: 600, lineHeight: "20px", letterSpacing: "0px" }
  label: { fontFamily: "Inter", fontSize: "15px", fontWeight: 500, lineHeight: "20px", letterSpacing: "0px" }
  action: { fontFamily: "Inter", fontSize: "14px", fontWeight: 600, lineHeight: "20px", letterSpacing: "0px" }
  body: { fontFamily: "Inter", fontSize: "14px", fontWeight: 400, lineHeight: "20px", letterSpacing: "0px" }
  status: { fontFamily: "Inter", fontSize: "13px", fontWeight: 600, lineHeight: "18px", letterSpacing: "0px" }
  help: { fontFamily: "Inter", fontSize: "13px", fontWeight: 400, lineHeight: "18px", letterSpacing: "0px" }
  caption: { fontFamily: "Inter", fontSize: "12px", fontWeight: 400, lineHeight: "15px", letterSpacing: "0px" }

rounded:
  field: "8px"
  navigation: "12px"
  group: "16px"
  dialog: "20px"
  window: "28px"
  round: "9999px"

spacing:
  micro: "4px"
  compact: "8px"
  control: "12px"
  group: "16px"
  section: "24px"
  panel: "32px"

components:
  button-primary-default: { variants: "Hierarchy=Primary, State=Default", sampleSize: "152 × 36", backgroundColor: "{colors.action-primary}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-inverse}", typography: "{typography.action}" }
  button-primary-hover: { variants: "Hierarchy=Primary, State=Hover", sampleSize: "152 × 36", backgroundColor: "{colors.action-hover}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-inverse}", typography: "{typography.action}" }
  button-primary-pressed: { variants: "Hierarchy=Primary, State=Pressed", sampleSize: "152 × 36", backgroundColor: "{colors.action-pressed}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-inverse}", typography: "{typography.action}" }
  button-primary-focus: { variants: "Hierarchy=Primary, State=Focus", sampleSize: "152 × 36", backgroundColor: "{colors.action-primary}", borderColor: "{colors.surface-backdrop}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-inverse}", typography: "{typography.action}" }
  button-primary-disabled: { variants: "Hierarchy=Primary, State=Disabled", sampleSize: "152 × 36", backgroundColor: "{colors.surface-disabled}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.action}" }
  button-primary-loading: { variants: "Hierarchy=Primary, State=Loading", sampleSize: "152 × 36", backgroundColor: "{colors.action-primary}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-inverse}", typography: "{typography.action}" }
  button-secondary-default: { variants: "Hierarchy=Secondary, State=Default", sampleSize: "152 × 36", backgroundColor: "{colors.surface-group}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-primary}", typography: "{typography.action}" }
  button-secondary-hover: { variants: "Hierarchy=Secondary, State=Hover", sampleSize: "152 × 36", backgroundColor: "{colors.surface-hover}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-primary}", typography: "{typography.action}" }
  button-secondary-pressed: { variants: "Hierarchy=Secondary, State=Pressed", sampleSize: "152 × 36", backgroundColor: "{colors.surface-pressed}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.action}" }
  button-secondary-focus: { variants: "Hierarchy=Secondary, State=Focus", sampleSize: "152 × 36", backgroundColor: "{colors.surface-group}", borderColor: "{colors.surface-backdrop}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.text-primary}", typography: "{typography.action}" }
  button-secondary-disabled: { variants: "Hierarchy=Secondary, State=Disabled", sampleSize: "152 × 36", backgroundColor: "{colors.surface-disabled}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.action}" }
  text-field-default: { variants: "State=Default", sampleSize: "176 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  text-field-hover: { variants: "State=Hover", sampleSize: "176 × 34", backgroundColor: "{colors.surface-hover}", borderColor: "{colors.action-primary}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  text-field-pressed: { variants: "State=Pressed", sampleSize: "176 × 34", backgroundColor: "{colors.surface-pressed}", borderColor: "{colors.action-primary}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  text-field-focus: { variants: "State=Focus", sampleSize: "176 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.focus-ring}", borderWidth: "2px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  text-field-disabled: { variants: "State=Disabled", sampleSize: "176 × 34", backgroundColor: "{colors.surface-disabled}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.body}" }
  text-field-empty: { variants: "State=Empty", sampleSize: "176 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.body}" }
  text-field-error: { variants: "State=Error", sampleSize: "176 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.feedback-error}", borderWidth: "2px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.feedback-error}", typography: "{typography.body}" }
  text-field-read-only: { variants: "State=ReadOnly", sampleSize: "176 × 34", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  select-default: { variants: "State=Default", sampleSize: "188 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  select-hover: { variants: "State=Hover", sampleSize: "188 × 34", backgroundColor: "{colors.surface-hover}", borderColor: "{colors.action-primary}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  select-pressed: { variants: "State=Pressed", sampleSize: "188 × 34", backgroundColor: "{colors.surface-pressed}", borderColor: "{colors.action-primary}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  select-focus: { variants: "State=Focus", sampleSize: "188 × 34", backgroundColor: "{colors.surface-field}", borderColor: "{colors.focus-ring}", borderWidth: "2px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  select-disabled: { variants: "State=Disabled", sampleSize: "188 × 34", backgroundColor: "{colors.surface-disabled}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.body}" }
  select-read-only: { variants: "State=ReadOnly", sampleSize: "188 × 34", rounded: "{rounded.field}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.body}" }
  switch-off-default: { variants: "Value=Off, State=Default", sampleSize: "36 × 20", backgroundColor: "{colors.border-control}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-off-hover: { variants: "Value=Off, State=Hover", sampleSize: "36 × 20", backgroundColor: "{colors.text-secondary}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-off-pressed: { variants: "Value=Off, State=Pressed", sampleSize: "36 × 20", backgroundColor: "{colors.text-primary}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-off-focus: { variants: "Value=Off, State=Focus", sampleSize: "36 × 20", backgroundColor: "{colors.border-control}", borderColor: "{colors.focus-ring}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-off-disabled: { variants: "Value=Off, State=Disabled", sampleSize: "36 × 20", backgroundColor: "{colors.surface-disabled}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.border-control}" }
  switch-on-default: { variants: "Value=On, State=Default", sampleSize: "36 × 20", backgroundColor: "{colors.action-primary}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-on-hover: { variants: "Value=On, State=Hover", sampleSize: "36 × 20", backgroundColor: "{colors.action-hover}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-on-pressed: { variants: "Value=On, State=Pressed", sampleSize: "36 × 20", backgroundColor: "{colors.action-pressed}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-on-focus: { variants: "Value=On, State=Focus", sampleSize: "36 × 20", backgroundColor: "{colors.action-primary}", borderColor: "{colors.surface-backdrop}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.surface-group}" }
  switch-on-disabled: { variants: "Value=On, State=Disabled", sampleSize: "36 × 20", backgroundColor: "{colors.surface-disabled}", borderColor: "{colors.border-control}", borderWidth: "1px", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.border-control}" }
  navigation-item-idle-default: { variants: "Value=Idle, State=Default", sampleSize: "192 × 42", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-idle-hover: { variants: "Value=Idle, State=Hover", sampleSize: "192 × 42", backgroundColor: "{colors.surface-hover}", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-idle-pressed: { variants: "Value=Idle, State=Pressed", sampleSize: "192 × 42", backgroundColor: "{colors.surface-pressed}", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-idle-focus: { variants: "Value=Idle, State=Focus", sampleSize: "192 × 42", borderColor: "{colors.focus-ring}", borderWidth: "2px", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", textColor: "{colors.text-primary}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-selected-default: { variants: "Value=Selected, State=Default", sampleSize: "192 × 42", backgroundColor: "{colors.surface-group}", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.selection-text}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-selected-hover: { variants: "Value=Selected, State=Hover", sampleSize: "192 × 42", backgroundColor: "{colors.surface-hover}", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.selection-text}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-selected-pressed: { variants: "Value=Selected, State=Pressed", sampleSize: "192 × 42", backgroundColor: "{colors.surface-pressed}", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.selection-text}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  navigation-item-selected-focus: { variants: "Value=Selected, State=Focus", sampleSize: "192 × 42", backgroundColor: "{colors.surface-group}", borderColor: "{colors.focus-ring}", borderWidth: "2px", rounded: "{rounded.navigation}", direction: "row", padding: "0px {spacing.control}", gap: "{spacing.compact}", elevation: "elevation.control", textColor: "{colors.selection-text}", typography: "{typography.label}", detailColors: "{colors.action-primary} {colors.text-inverse}" }
  swatch-idle-default: { variants: "Value=Idle, State=Default", sampleSize: "32 × 32", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.caption-yellow}" }
  swatch-idle-hover: { variants: "Value=Idle, State=Hover", sampleSize: "32 × 32", backgroundColor: "{colors.surface-hover}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.caption-yellow}" }
  swatch-idle-pressed: { variants: "Value=Idle, State=Pressed", sampleSize: "32 × 32", backgroundColor: "{colors.surface-pressed}", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.caption-yellow}" }
  swatch-idle-focus: { variants: "Value=Idle, State=Focus", sampleSize: "32 × 32", borderColor: "{colors.text-primary}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", detailColors: "{colors.caption-yellow}" }
  swatch-selected-default: { variants: "Value=Selected, State=Default", sampleSize: "32 × 32", borderColor: "{colors.action-primary}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", textColor: "{colors.caption-black}", typography: "{typography.action}", detailColors: "{colors.caption-yellow}" }
  swatch-selected-hover: { variants: "Value=Selected, State=Hover", sampleSize: "32 × 32", backgroundColor: "{colors.surface-hover}", borderColor: "{colors.action-primary}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", textColor: "{colors.caption-black}", typography: "{typography.action}", detailColors: "{colors.caption-yellow}" }
  swatch-selected-pressed: { variants: "Value=Selected, State=Pressed", sampleSize: "32 × 32", backgroundColor: "{colors.surface-pressed}", borderColor: "{colors.action-primary}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", textColor: "{colors.caption-black}", typography: "{typography.action}", detailColors: "{colors.caption-yellow}" }
  swatch-selected-focus: { variants: "Value=Selected, State=Focus", sampleSize: "32 × 32", borderColor: "{colors.action-primary}", borderWidth: "2px", rounded: "{rounded.round}", direction: "row", textColor: "{colors.caption-black}", typography: "{typography.action}", detailColors: "{colors.caption-yellow}" }
  slider-default: { variants: "State=Default", sampleSize: "196 × 32", direction: "row", detailColors: "{colors.action-primary} {colors.surface-group} {colors.border-divider}" }
  slider-hover: { variants: "State=Hover", sampleSize: "196 × 32", direction: "row", detailColors: "{colors.action-hover} {colors.surface-hover} {colors.border-divider}" }
  slider-pressed: { variants: "State=Pressed", sampleSize: "196 × 32", direction: "row", detailColors: "{colors.action-pressed} {colors.surface-pressed} {colors.border-divider}" }
  slider-focus: { variants: "State=Focus", sampleSize: "196 × 32", direction: "row", detailColors: "{colors.action-primary} {colors.surface-group} {colors.border-divider}" }
  slider-disabled: { variants: "State=Disabled", sampleSize: "196 × 32", direction: "row", detailColors: "{colors.border-control} {colors.surface-disabled} {colors.border-divider}" }
  connection-status-offline: { variants: "State=Offline", sampleSize: "100 × 26", backgroundColor: "{colors.surface-disabled}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.compact}", gap: "{spacing.compact}", textColor: "{colors.text-secondary}", typography: "{typography.status}", detailColors: "{colors.text-secondary}" }
  connection-status-authenticating: { variants: "State=Authenticating", sampleSize: "152 × 26", backgroundColor: "{colors.surface-hover}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.compact}", gap: "{spacing.compact}", textColor: "{colors.feedback-info}", typography: "{typography.status}" }
  connection-status-online: { variants: "State=Online", sampleSize: "100 × 26", backgroundColor: "{colors.feedback-success-bg}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.compact}", gap: "{spacing.compact}", textColor: "{colors.feedback-success}", typography: "{typography.status}", detailColors: "{colors.feedback-success}" }
  connection-status-error: { variants: "State=Error", sampleSize: "100 × 26", backgroundColor: "{colors.feedback-error-bg}", rounded: "{rounded.round}", direction: "row", padding: "0px {spacing.compact}", gap: "{spacing.compact}", textColor: "{colors.feedback-error}", typography: "{typography.status}" }
  caption-palette: { sampleSize: "696 × 80", backgroundColor: "{colors.surface-group}", rounded: "{rounded.group}", direction: "row", padding: "0px {spacing.group}", gap: "{spacing.control}", textColor: "{colors.text-primary}", typography: "{typography.label}", children: "Swatch", detailColors: "{colors.caption-white} {colors.caption-black} {colors.caption-gray} {colors.caption-red} {colors.caption-orange} {colors.caption-yellow} {colors.caption-green} {colors.caption-blue} {colors.caption-purple} {colors.caption-brown}" }
  caption-adjustment: { sampleSize: "696 × 72", backgroundColor: "{colors.surface-group}", rounded: "{rounded.group}", direction: "row", padding: "0px {spacing.group}", gap: "{spacing.control}", textColor: "{colors.text-primary}", typography: "{typography.label}", children: "Slider", detailColors: "{colors.action-primary} {colors.surface-group} {colors.border-divider} {colors.surface-disabled}" }
  action-bar: { sampleSize: "696 × 64", direction: "row", gap: "{spacing.group}", textColor: "{colors.text-primary}", typography: "{typography.action}", children: "Button", detailColors: "{colors.surface-group} {colors.action-primary}" }
  connection-group: { sampleSize: "696 × 172", backgroundColor: "{colors.surface-group}", borderColor: "{colors.border-divider}", borderWidth: "1px", rounded: "{rounded.group}", direction: "column", padding: "0px {spacing.group}", textColor: "{colors.text-secondary}", typography: "{typography.status}", children: "ConnectionStatus, Button, TextField, Switch", detailColors: "{colors.surface-disabled} {colors.text-secondary} {colors.border-divider} {colors.surface-field} {colors.surface-group} {colors.border-control}" }
  auth-alert: { sampleSize: "384 × 252", backgroundColor: "{colors.surface-group}", rounded: "{rounded.dialog}", direction: "column", padding: "0px {spacing.section}", gap: "{spacing.control}", elevation: "elevation.dialog", textColor: "{colors.text-primary}", typography: "{typography.title}", children: "Button", detailColors: "{colors.feedback-error-bg} {colors.action-primary} {colors.feedback-error}" }
  caption-preview: { sampleSize: "648 × 112", direction: "column", padding: "0px {spacing.group}", textColor: "{colors.caption-yellow}", typography: "{typography.subtitle}", detailColors: "{colors.caption-black}" }
  dock-e-finder-16: { sampleSize: "16 × 16", source: "Dock e Finder · 16", rounded: "3.76px" }
  dock-e-finder-32: { sampleSize: "32 × 32", source: "Dock e Finder · 32", rounded: "7.52px" }
  dock-e-finder-48: { sampleSize: "48 × 48", source: "Dock e Finder · 48", rounded: "11.28px" }
  dock-e-finder-80: { sampleSize: "80 × 80", source: "Dock e Finder · 80", rounded: "18.8px" }
  dock-e-finder-144: { sampleSize: "144 × 144", source: "Dock e Finder · 144", rounded: "33.84px" }
  mascara-18-claro: { sampleSize: "18 × 18", source: "Máscara · 18 / Claro" }
  mascara-18-escuro: { sampleSize: "18 × 18", source: "Máscara · 18 / Escuro" }
  mascara-24-claro: { sampleSize: "24 × 24", source: "Máscara · 24 / Claro" }
  mascara-24-escuro: { sampleSize: "24 × 24", source: "Máscara · 24 / Escuro" }
  mascara-100-claro: { sampleSize: "100 × 100", source: "Máscara · 100 / Claro" }
  mascara-100-escuro: { sampleSize: "100 × 100", source: "Máscara · 100 / Escuro" }
  menu-legenda-captura-em-andamento: { sampleSize: "251 × 190", source: "MenuLegenda · Captura em andamento", rounded: "18px" }
  menu-legenda-conectando: { sampleSize: "251 × 190", source: "MenuLegenda · Conectando", rounded: "18px" }
  menu-legenda-desconectado: { sampleSize: "251 × 190", source: "MenuLegenda · Desconectado", rounded: "18px" }
  menu-legenda-encerrando: { sampleSize: "251 × 190", source: "MenuLegenda · Encerrando", rounded: "18px" }
  menu-legenda-iniciando: { sampleSize: "251 × 190", source: "MenuLegenda · Iniciando", rounded: "18px" }
  menu-legenda-pronto-para-iniciar: { sampleSize: "251 × 190", source: "MenuLegenda · Pronto para iniciar", rounded: "18px" }
---

## Overview

O YAML registra a extração do Penpot, incluindo amostras de produto. Na biblioteca interna,
usar os fundamentos de interface e os padrões de apresentação descritos na
[fronteira do catálogo](DESIGN-SYSTEM.md#fronteira-da-biblioteca). Os nomes de origem,
valores e dimensões da extração permitem rastrear o desenho. Entradas de menu, marca,
legendas e materiais nativos registram aplicações próprias do Subtitle Generator.

O [catálogo no Penpot](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=1363cda7-1338-804d-8009-20c558d78585) reúne a identidade, os controles
e as composições de Preferências. A abertura usa o ícone do aplicativo, o nome Névoa alpina
em {typography.display} e um índice dividido por função. Os títulos começam à esquerda e
as linhas finas separam assuntos.

O painel amplo agrupa configurações por tarefa. A sequência rótulo, controle e valor facilita
a comparação entre linhas. Nas ações, {colors.action-primary} concentra a atenção em Confirmar.
Uma ação sobre {colors.surface-group} mantém o comando secundário disponível ao lado dela.

A leitura sobre vídeo tem uma escala própria. A pessoa escolhe o texto, o contorno e o fundo
da legenda independentemente do material da janela. A marca usa a mesma silhueta de balão
na barra e no ícone colorido do aplicativo.

**Key Characteristics:**

- Uma família no arquivo, com 11 estilos de texto.
- Um painel de {colors.surface-panel} e grupos de {colors.surface-group}.
- Ações de 36 e campos de 34 com alturas de referência distintas.
- Margens de {spacing.panel} dentro de Preferências.
- Dez cores fixas para a legenda e uma escolha adicional de ausência onde permitida.
- Duas aparências observadas para o menu da barra.

## Colors

> Source: Catálogo local do Penpot, conjuntos `primitives`, `semantic` e `modes/light`.
> As cores do mapa são valores resolvidos. A [tabela de aliases](DESIGN-SYSTEM.md#catálogo-de-tokens)
> registra os valores brutos, opacidades e referências entre níveis.

| Nome no Penpot | Nome portátil |
| --- | --- |
| `color.menu.dark` | `{colors.menu-dark}` |
| `color.menu.online-dark` | `{colors.menu-online-dark}` |
| `color.brand.start` | `{colors.brand-start}` |
| `color.brand.end` | `{colors.brand-end}` |
| `color.caption.white` | `{colors.caption-white}` |
| `color.caption.black` | `{colors.caption-black}` |
| `color.caption.gray` | `{colors.caption-gray}` |
| `color.caption.red` | `{colors.caption-red}` |
| `color.caption.orange` | `{colors.caption-orange}` |
| `color.caption.yellow` | `{colors.caption-yellow}` |
| `color.caption.green` | `{colors.caption-green}` |
| `color.caption.blue` | `{colors.caption-blue}` |
| `color.caption.purple` | `{colors.caption-purple}` |
| `color.caption.brown` | `{colors.caption-brown}` |
| `color.surface.backdrop` | `{colors.surface-backdrop}` |
| `color.surface.panel` | `{colors.surface-panel}` |
| `color.surface.group` | `{colors.surface-group}` |
| `color.surface.field` | `{colors.surface-field}` |
| `color.surface.disabled` | `{colors.surface-disabled}` |
| `color.surface.hover` | `{colors.surface-hover}` |
| `color.surface.pressed` | `{colors.surface-pressed}` |
| `color.text.primary` | `{colors.text-primary}` |
| `color.text.secondary` | `{colors.text-secondary}` |
| `color.text.inverse` | `{colors.text-inverse}` |
| `color.icon.default` | `{colors.icon-default}` |
| `color.border.divider` | `{colors.border-divider}` |
| `color.border.control` | `{colors.border-control}` |
| `color.action.primary` | `{colors.action-primary}` |
| `color.action.hover` | `{colors.action-hover}` |
| `color.action.pressed` | `{colors.action-pressed}` |
| `color.focus.ring` | `{colors.focus-ring}` |
| `color.selection.text` | `{colors.selection-text}` |
| `color.feedback.success` | `{colors.feedback-success}` |
| `color.feedback.warning` | `{colors.feedback-warning}` |
| `color.feedback.error` | `{colors.feedback-error}` |
| `color.feedback.info` | `{colors.feedback-info}` |
| `color.feedback.success-bg` | `{colors.feedback-success-bg}` |
| `color.feedback.error-bg` | `{colors.feedback-error-bg}` |

### Brand & Accent

O ícone de Dock e Finder usa {colors.brand-start} e {colors.brand-end}. A máscara da barra
é monocromática. O botão principal passa de {colors.action-primary} para {colors.action-hover}
e {colors.action-pressed}. A tinta de seleção é {colors.selection-text}.

### Surface

Na amostra, {colors.surface-panel} aparece a 97% e {colors.surface-group} a 81%. Os campos usam
{colors.surface-field}. A biblioteca pode compor o fundo da superfície com opacidade própria,
mantendo o conteúdo independente. A legenda de demonstração usa {colors.caption-black} a 60%.
O menu escuro documenta {colors.menu-dark} e {colors.menu-online-dark} na
[comparação entre menus](DESIGN-SYSTEM.md#temas-e-contraste), como referência da integração nativa.

### Text

Usar {colors.text-primary} para rótulos e valores principais, {colors.text-secondary} para
orientação e {colors.text-inverse} sobre a ação azul. Ícones de apoio usam {colors.icon-default}.

### Semantic

A confirmação usa {colors.feedback-success} sobre {colors.feedback-success-bg}. A falha usa
{colors.feedback-error} sobre {colors.feedback-error-bg}. Para andamento e orientação, usar
{colors.feedback-info}. O aviso {colors.feedback-warning} é uma extensão em revisão.

## Typography

### Font Family

Inter está disponível no Penpot. A referência do produto no macOS é SF Pro. Conferir as
métricas da fonte de sistema ao revisar as quebras de linha.

### Hierarchy

| Estilo | Papel |
| --- | --- |
| `{typography.subtitle}` | Legenda de demonstração a 200% |
| `{typography.display}` | Abertura da documentação |
| `{typography.title}` | Título do painel |
| `{typography.menu}` | Comando no menu |
| `{typography.heading}` | Título do grupo |
| `{typography.label}` | Rótulo persistente |
| `{typography.action}` | Comando de botão |
| `{typography.body}` | Valor ou texto de consulta |
| `{typography.status}` | Nome do estado |
| `{typography.help}` | Explicação, unidade ou recuperação |
| `{typography.caption}` | Legenda auxiliar curta |

### Principles

As alturas do mapa representam o corpo multiplicado pela entrelinha do estilo e arredondado
ao pixel. A entreletra é zero. Manter o valor de um campo em {typography.body} e a ação em
{typography.action}. A diferença é de peso, com o mesmo corpo.

## Layout

### Spacing System

A unidade é {spacing.micro}. Usar {spacing.compact} entre elementos próximos,
{spacing.control} para o recuo do campo, {spacing.group} dentro de grupos,
{spacing.section} entre seções e {spacing.panel} na margem ampla.

### Grid & Container

A composição de referência mede 984 × 688, com lateral de 220 e três colunas no painel.
A confirmação termina a sequência de ações. Os tamanhos do mapa em `sampleSize` referem-se
ao componente principal medido no Penpot. A ordem do recuo é vertical e horizontal quando
há dois valores.

### Whitespace Philosophy

Manter próximos o ajuste e a unidade, e a falha e sua orientação. Separar blocos de tarefas
com mais espaço do que o das linhas internas.

## Elevation & Depth

O divisor {colors.border-divider} separa linhas. O contorno funcional usa {colors.border-control}.
Os tokens de elevação têm deslocamento horizontal e expansão zero. Os pares de deslocamento
vertical e desfoque são 2/4 para controle, 9/24 para folha, 10/24 para menu e 20/44 para janela.
O [catálogo de elevação](DESIGN-SYSTEM.md#elevação) contém os valores RGBA.

## Shapes

### Border Radius Scale

Usar {rounded.field} para entrada, {rounded.navigation} para o item lateral, {rounded.group}
para grupos, {rounded.dialog} para a folha e {rounded.window} para a janela. {rounded.round}
limita as extremidades à metade da menor dimensão.

## Components

> Source: Componentes principais locais e propriedades das variantes em Components. Cada
> combinação tem uma chave própria no YAML. Para elementos com vários textos, os campos
> `typography` e `textColor` descrevem o rótulo ou um texto representativo. Os campos
> `detailColors` e `children` registram amostras dos elementos internos.

As combinações de controles presentes no mapa fixam a cobertura de referência. Em Button,
por exemplo, o estado Loading acompanha a hierarquia Primary. Os nomes e exemplos de
Preferências nas fichas abaixo registram sua origem. Os componentes reutilizáveis recebem os
dados do consumidor conforme os [contratos de apresentação](FLUTTER-HANDOFF.md#contratos-de-apresentação).

### Button

**`button-primary-default`** — Executar uma ação com hierarquia primária ou secundária.

- Rótulo e sinal de andamento quando aplicável. Crescer com o verbo. Impedir duplo acionamento. Anunciar progresso e resultado.
- Amostra de 152 × 36 px com fundo {colors.action-primary}, texto {colors.text-inverse}, estilo {typography.action}, raio {rounded.round}, recuo 0px {spacing.control}, intervalo {spacing.compact}.
- Eixos observados em 11 combinações. Hierarchy=Primary / Secondary. State=Default / Hover / Pressed / Focus / Disabled / Loading.

### TextField

**`text-field-default`** — Editar ou consultar um valor textual.

- Área de entrada e valor. A linha fornece rótulo, unidade e mensagem. Expandir com o espaço disponível. Vincular erro e instrução ao campo. Conservar o valor em consulta.
- Amostra de 176 × 34 px com fundo {colors.surface-field}, texto {colors.text-primary}, estilo {typography.body}, raio {rounded.field}, recuo 0px {spacing.control}, intervalo {spacing.compact}.
- Eixos observados em 8 combinações. State=Default / Hover / Pressed / Focus / Disabled / Empty / Error / ReadOnly.

### Select

**`select-default`** — Escolher um valor entre opções fornecidas.

- Valor atual e indicador de abertura. Expandir o texto antes de ocultar detalhes. Permitir setas e Escape. Anunciar seleção e disponibilidade.
- Amostra de 188 × 34 px com fundo {colors.surface-field}, texto {colors.text-primary}, estilo {typography.body}, raio {rounded.field}, recuo 0px {spacing.control}, intervalo {spacing.compact}.
- Eixos observados em 6 combinações. State=Default / Hover / Pressed / Focus / Disabled / ReadOnly.

### Switch

**`switch-off-default`** — Alternar uma opção binária.

- Trilho e indicador móvel. A posição do indicador comunica o valor mesmo sem cor. Manter o indicador circular. Permitir Espaço e comunicar o estado junto do rótulo.
- Amostra de 36 × 20 px com fundo {colors.border-control}, raio {rounded.round}, detalhes {colors.surface-group}.
- Eixos observados em 10 combinações. Value=Off / On. State=Default / Hover / Pressed / Focus / Disabled.

### NavigationItem

**`navigation-item-idle-default`** — Selecionar uma seção.

- Símbolo, nome da seção e área de realce. Ocupar a largura útil da lateral. Indicar seleção e foco separadamente.
- Amostra de 192 × 42 px com texto {colors.text-primary}, estilo {typography.label}, raio {rounded.navigation}, recuo 0px {spacing.control}, intervalo {spacing.compact}, detalhes {colors.action-primary} {colors.text-inverse}.
- Eixos observados em 8 combinações. Value=Idle / Selected. State=Default / Hover / Pressed / Focus.

### Swatch

**`swatch-idle-default`** — Representar uma opção de cor.

- Alvo de 32, disco de 22 e marca no estado selecionado. Amostra amarela no quadro de variantes. Conservar o alvo ao quebrar a linha. Expor nome, grupo e seleção. Representar Sem cor por símbolo próprio na paleta que admite ausência.
- Amostra de 32 × 32 px com raio {rounded.round}, detalhes {colors.caption-yellow}.
- Eixos observados em 8 combinações. Value=Idle / Selected. State=Default / Hover / Pressed / Focus.

### Slider

**`slider-default`** — Ajustar um valor dentro de uma faixa.

- Trilho, progresso e indicador. Estender o trilho. Aceitar clique, arraste e setas com anúncio do valor. Quando a parte inativa identifica o percurso, usar um sinal funcional que atenda ao contraste do [catálogo](DESIGN-SYSTEM.md#temas-e-contraste).
- Amostra de 196 × 32 px com detalhes {colors.action-primary} {colors.surface-group} {colors.border-divider}.
- Eixos observados em 5 combinações. State=Default / Hover / Pressed / Focus / Disabled.

### ConnectionStatus

**`connection-status-offline`** — Referência para a apresentação neutra de um indicador.

- O exemplo usa marcador para Offline e Online, progresso durante autenticação e símbolo de alerta para falha. Na biblioteca, o indicador combina um sinal passivo e o texto fornecido, com anúncio nas transições relevantes.
- Amostra de 100 × 26 px com fundo {colors.surface-disabled}, texto {colors.text-secondary}, estilo {typography.status}, raio {rounded.round}, recuo 0px {spacing.compact}, intervalo {spacing.compact}, detalhes {colors.text-secondary}.
- Eixos observados em 4 combinações. State=Offline / Authenticating / Online / Error.

### CaptionPalette

**`caption-palette`** — Escolher cor de texto, contorno ou fundo.

- Rótulo, opções em ordem estável e valor por extenso. Quebrar o conjunto mantendo uma parada de Tab. A aplicação fornece uma opção explícita de ausência de cor quando fizer parte da escolha.
- Amostra de 696 × 80 px com fundo {colors.surface-group}, texto {colors.text-primary}, estilo {typography.label}, raio {rounded.group}, recuo 0px {spacing.group}, intervalo {spacing.control}, detalhes {colors.caption-white} {colors.caption-black} {colors.caption-gray} {colors.caption-red} {colors.caption-orange} {colors.caption-yellow} {colors.caption-green} {colors.caption-blue} {colors.caption-purple} {colors.caption-brown}.

### CaptionAdjustment

**`caption-adjustment`** — Mostrar um ajuste de leitura e seu valor.

- Rótulo, controle de faixa e número com unidade. Empilhar ao faltar espaço. Comunicar a condição de bloqueio e preservar o valor anterior.
- Amostra de 696 × 72 px com fundo {colors.surface-group}, texto {colors.text-primary}, estilo {typography.label}, raio {rounded.group}, recuo 0px {spacing.group}, intervalo {spacing.control}, detalhes {colors.action-primary} {colors.surface-group} {colors.border-divider} {colors.surface-disabled}.

### ActionBar

**`action-bar`** — Separar restauração, pendência e confirmação.

- Apresentar a ação principal, a ação secundária quando fornecida e o feedback informado. Alinhar a ação principal à direita. Permitir quebra mantendo a ordem de foco e acesso ao final da rolagem. Restaurar e Aplicar são exemplos de rótulo do aplicativo.
- Amostra de 696 × 64 px com texto {colors.text-primary}, estilo {typography.action}, intervalo {spacing.group}, detalhes {colors.surface-group} {colors.action-primary}.

### ConnectionGroup

**`connection-group`** — Exibir conexão e permitir ação imediata.

- Na amostra, o aplicativo apresenta estado, comando, arquivo com seletor e opção de autenticação na inicialização. O padrão compartilhado agrupa conteúdo e ações fornecidos, reserva espaço para progresso ou erro e conserva o foco quando o conteúdo muda.
- Amostra de 696 × 172 px com fundo {colors.surface-group}, texto {colors.text-secondary}, estilo {typography.status}, raio {rounded.group}, recuo 0px {spacing.group}, detalhes {colors.surface-disabled} {colors.text-secondary} {colors.border-divider} {colors.surface-field} {colors.surface-group} {colors.border-control}.

### AuthAlert

**`auth-alert`** — Explicar falha de autenticação.

- Receber título, mensagem, orientação e ação. Crescer verticalmente, focar a ação indicada e restaurar o foco após fechar. A aplicação define a abertura e fornece a mensagem sanitizada quando o contexto exigir.
- Amostra de 384 × 252 px com fundo {colors.surface-group}, texto {colors.text-primary}, estilo {typography.title}, raio {rounded.dialog}, recuo 0px {spacing.section}, intervalo {spacing.control}, detalhes {colors.feedback-error-bg} {colors.action-primary} {colors.feedback-error}.

### CaptionPreview

**`caption-preview`** — Conferir a legenda sobre o conteúdo.

- Apresentar conteúdo pronto em uma superfície passiva com fundo independente. Na aplicação, o texto de demonstração, a escala, o limite por linha e a janela externa seguem o fluxo de legendas.
- Amostra de 648 × 112 px com texto {colors.caption-yellow}, estilo {typography.subtitle}, recuo 0px {spacing.group}, detalhes {colors.caption-black}.

### MenuLegenda

**`menu-legenda-desconectado`** — Informar a conexão e oferecer ações de captura, Preferências e saída.

- Os seis componentes existentes medem 251 × 190. O estado tem um marcador passivo, com dois divisores entre grupos e realce em {colors.action-primary}.
- A lista de [componentes herdados](DESIGN-SYSTEM.md#componentes-herdados) mapeia os nomes aos momentos da sessão. A aparência do macOS varia independentemente da conexão.

### Marca

**`mascara-18-claro`** e **`dock-e-finder-16`** — Identificar o app na barra e no desktop.

- A barra usa máscara monocromática em 18, 24 e 100. O ícone usa base azul em 16, 32, 48, 80 e 144. Até 18, simplificar a onda para três hastes e uma linha de texto.

## Do's and Don'ts

### Do

- Preservar a ordem das opções fornecidas.
- Usar os rótulos e as ações fornecidos pelo consumidor.
- Combinar texto e sinal visual ao apresentar um estado.
- Reutilizar os componentes da biblioteca e variar a instância pelo eixo correspondente.

### Don't

- Evitar {colors.border-divider} como único limite de um campo.
- Manter o gradiente de {colors.brand-start} a {colors.brand-end} fora da máscara monocromática.
- Aplicar a opacidade à superfície de fundo, preservando a legibilidade do conteúdo.

## Iteration Guide

1. Localizar a família pelo nome em `components`. Conferir a combinação de eixos e a
   composição principal na [página Components](https://design.penpot.app/?screen=workspace&team-id=f432ccc7-88a4-805f-8009-208e4c22517e&file-id=f432ccc7-88a4-805f-8009-208ee8f7fdce&page-id=1363cda7-1338-804d-8009-20c558d78585).
2. Selecionar papéis de superfície e texto. Começar por {colors.surface-group} e
   {typography.body} para um valor de formulário. Usar o destaque de ação na confirmação.
3. Testar variações de conteúdo em uma instância e conferir o [roteiro para macOS](FLUTTER-HANDOFF.md).
4. Antes de adotar o sistema nos protótipos ou na aplicação, obter a aprovação do responsável.
   Em revisões futuras, extrair os valores novamente e validar referências e contraste.

## Known Gaps

- Preferências tem somente a referência clara. O menu apresenta os dois materiais.
- O mapa condensa os tokens de cor em papéis semânticos. Medidas de controle, opacidades,
  aliases e sombras completas estão no [catálogo técnico](DESIGN-SYSTEM.md).
- Os dezessete componentes originais de menu e marca conservam os estilos locais. O campo
  `source` identifica cada um deles. A extração preserva as dimensões sem converter gradientes em cores sólidas.
- A largura compacta, o comportamento com texto ampliado, o material nativo, as transições,
  o teclado e o VoiceOver precisam de validação no macOS. A página documenta estados estáticos.
