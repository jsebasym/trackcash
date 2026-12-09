---
name: TrackCash — Sistema de Diseño"
description: "Sistema de diseño sereno, preciso y táctil para una app móvil de finanzas personales y presupuesto, construido sobre grafito, salvia suave, blanco cálido, azul petróleo y arena."
---

## Overview

**Caudal** es una aplicación móvil de finanzas personales y control de presupuesto pensada para personas que buscan claridad inmediata sobre su dinero sin ruido visual ni jerga bancaria. La estética combina **minimalismo editorial** con **capas tonales suaves**: fondos limpios en blanco cálido (`#fffcff`) y niebla salvia (`#e0e6db`), acentos en azul petróleo (`#2680a6`) para decisiones y métricas clave, detalles en arena cálida (`#c3b299`) para categorías y metas de ahorro, y grafito (`#50514f`) para anclar la jerarquía tipográfica.

La experiencia transmite calma, precisión y control cotidiano: números tabulares bien espaciados, tarjetas con respiro generoso y una lectura rápida en una sola mirada.

## Colors

La paleta parte directamente de los cinco colores definidos para la marca, preservados exactamente como tokens base (`brand-charcoal`, `brand-sage`, `brand-white`, `brand-teal`, `brand-sand`), y se expande con tonos derivados para garantizar contraste WCAG AA (≥ 4.5:1) en textos, contenedores y estados semánticos.

- **Brand Teal (`#2680a6`):** Color protagonista de marca, usado en barras de progreso, gráficos e indicadores de flujo positivo. Para botones con texto blanco se emplea `primary` (`#006688`) para asegurar contraste accesible.
- **Brand Sage (`#e0e6db`):** Superficie secundaria y contenedores suaves que separan bloques sin necesidad de bordes pesados.
- **Brand Sand (`#c3b299`):** Acento cálido para metas de ahorro, presupuestos y categorías discretas.
- **Brand Charcoal (`#50514f`):** Texto secundario, iconografía neutra y ancla de la identidad visual.
- **Brand White (`#fffcff`):** Lienzo principal en modo claro.

```yaml
colors:
  brand-charcoal: "#50514f"
  brand-sage: "#e0e6db"
  brand-white: "#fffcff"
  brand-teal: "#2680a6"
  brand-sand: "#c3b299"
  success: "#1F6E4A"
  on-success: "#FFFFFF"
  success-container: "#D8F3E5"
  on-success-container: "#0B3B24"
  warning: "#875301"
  on-warning: "#FFFFFF"
  warning-container: "#FFEEDF"
  on-warning-container: "#482A00"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
  error-container: "#FFDAD6"
  on-error-container: "#410002"
  light:
    primary: "#006688"
    on-primary: "#FFFFFF"
    primary-container: "#C2E8FF"
    on-primary-container: "#001E2C"
    secondary: "#6A5D48"
    on-secondary: "#FFFFFF"
    secondary-container: "#F3E0C5"
    on-secondary-container: "#231A0A"
    surface: "#fffcff"
    surface-dim: "#e0e6db"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F6F8F4"
    surface-container: "#e0e6db"
    surface-container-high: "#D6DDD1"
    on-surface: "#1A1C1A"
    on-surface-variant: "#50514f"
    outline: "#777775"
    outline-variant: "#C7C6C4"
  dark:
    primary: "#81D0F9"
    on-primary: "#003548"
    primary-container: "#004D67"
    on-primary-container: "#E2F3FF"
    secondary: "#D6C4AA"
    on-secondary: "#392F1D"
    secondary-container: "#514531"
    on-secondary-container: "#FFEED8"
    surface: "#141614"
    surface-dim: "#0E100E"
    surface-container-lowest: "#0E100E"
    surface-container-low: "#1A1C1A"
    surface-container: "#232623"
    surface-container-high: "#2F312F"
    on-surface: "#E3E2DF"
    on-surface-variant: "#C7C6C4"
    outline: "#90918E"
    outline-variant: "#464745"
```

## Typography

La tipografía combina **Red Hat Display** para cifras de saldo y encabezados con carácter geométrico, **Commissioner** para etiquetas, movimientos y lectura continua en pantallas móviles, y **Red Hat Mono** para códigos de referencia o folios puntuales. Toda cifra monetaria y porcentaje utiliza `tabular-nums` para alinear columnas y evitar saltos visuales.

```yaml
typography:
  display-lg:
    fontFamily: "Red Hat Display"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Red Hat Display"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.4px
  headline-lg:
    fontFamily: "Red Hat Display"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg-mobile:
    fontFamily: "Red Hat Display"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 30px
    letterSpacing: -0.2px
  headline-md:
    fontFamily: "Red Hat Display"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 26px
    letterSpacing: -0.15px
  title-md:
    fontFamily: "Commissioner"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-md:
    fontFamily: "Commissioner"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Commissioner"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 16px
    letterSpacing: 0.1px
  label-lg:
    fontFamily: "Commissioner"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Commissioner"
    fontSize: 11px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.3px
  mono-sm:
    fontFamily: "Red Hat Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

El diseño móvil sigue una cuadrícula fluida de **4 columnas** sobre un ancho de referencia de `390px`, con márgenes laterales de `20px` (`page-margin`) y separación estándar de `12px` a `16px` entre tarjetas y filas. La escala base de `4px` garantiza alineación vertical estricta entre encabezados, montos y controles.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 32px
  page-margin: 20px
```

## Elevation & Depth

La jerarquía visual se apoya en **capas tonales** y **bordes sutiles de bajo contraste** en lugar de sombras pesadas. El fondo general usa `surface` (`#fffcff`), las tarjetas de resumen y filtros usan `surface-container-low` (`#F6F8F4`) o `surface-container` (`#e0e6db`), y los elementos interactivos elevados como la barra de navegación inferior o hojas modales usan `surface-container-lowest` (`#FFFFFF`) con un borde `outline-variant` sutil.

## Shapes

Las esquinas redondeadas transmiten cercanía y orden sin perder precisión financiera: las tarjetas principales emplean `lg` (`16px`), los botones y chips de filtro usan `full` (`9999px`) o `md` (`12px`), y los campos de búsqueda o entrada usan `md` (`12px`).

```yaml
rounded:
  sm: 6px
  DEFAULT: 10px
  md: 12px
  lg: 16px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

El movimiento es ágil y contenido. Las transiciones de estado en botones y filtros ocurren en `120ms` para dar respuesta inmediata, mientras que la entrada de paneles o listas filtradas toma `220ms` con desaceleración suave. Solo se animan `transform`, `opacity` y color; se respeta `prefers-reduced-motion`.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 220ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tono de voz:** Claro, cercano y sereno. Habla en español neutro ("Tu saldo disponible", "Gasto del mes", "Registrar movimiento") y evita tecnicismos bancarios innecesarios.
- **Mayúsculas:** Tipo oración (*sentence case*) en títulos, botones, pestañas y etiquetas.
- **Etiquetas de acción:** Siempre con verbo de acción concreto ("Registrar gasto", "Ver movimientos", "Ajustar presupuesto").
- **Cifras y fechas:** Formato de moneda con símbolo `$`, separador de miles por coma y dos decimales (`$24,850.00`), fechas cortas en español (`8 dic`, `Hoy, 10:42`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **List** → `@components/list.html` — `list-single`, `list-two-line`, `list-leading-icon`, `list-trailing-action`, `list-interactive`, `list-interactive-2`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
