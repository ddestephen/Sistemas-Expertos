# Design system

Decisiones de diseño tomadas hasta ahora, con los nombres de variables y sus valores.
Los nombres siguen el formato de variables CSS (`--nombre`) y son los mismos que se
usarán en Figma (como variables) y en código.

**Estado:** fundamentos definidos. Pendientes al final del documento.

---

## Principios

1. **Confiable.** Consistente: el mismo elemento siempre se ve y se comporta igual.
2. **Claro antes que decorativo.** Jerarquía y orden; la estética sale de la prolijidad.
3. **Escritorio y celular desde el inicio.** Todo componente funciona en ambos.
4. **Profesional y sobrio.** Pocos colores, una tipografía, espacios generosos.

---

## Color

### Cómo se organiza

Dos niveles de variables:

- **Primitivas:** la paleta cruda (`--color-brand-600`). Los componentes **no** las usan directo.
- **Semánticas:** la intención (`--color-action-primary`). Es lo que usan los componentes.

Proporción en pantalla: ~90% neutros, ~5–8% marca, semánticos solo cuando hay algo que comunicar.

### Primitivas: marca (violeta)

Elegido sobre el azul petróleo (`#0E5E74`) porque queda claramente separado del azul
de los avisos "info". Contraste de `#5B3FA8` sobre blanco: ~7.7:1.

| Variable | Valor | Uso principal |
|---|---|---|
| `--color-brand-50` | `#F5F3FB` | Fondo de ítem activo, hover suave |
| `--color-brand-100` | `#ECE8F7` | Selección marcada, badges de marca |
| `--color-brand-200` | `#D9D1F0` | Borde de elementos seleccionados |
| `--color-brand-300` | `#BDB0E4` | Links en modo oscuro |
| `--color-brand-400` | `#9C88D4` | Íconos activos en modo oscuro |
| `--color-brand-500` | `#7A60C2` | Anillo de foco |
| `--color-brand-600` | `#5B3FA8` | **Color base**: botón principal, links |
| `--color-brand-700` | `#4A3389` | Hover del botón principal; texto sobre brand-50 |
| `--color-brand-800` | `#3B296C` | Botón presionado |
| `--color-brand-900` | `#2D2052` | Fondos de marca en modo oscuro |
| `--color-brand-950` | `#1C1435` | Fondos muy oscuros en modo oscuro |

### Primitivas: neutros (grises levemente teñidos de violeta)

El tinte debe sentirse, no verse.

| Variable | Valor | Uso principal |
|---|---|---|
| `--color-white` | `#FFFFFF` | Superficies (cards, tablas, modales) |
| `--color-neutral-50` | `#F8F8FB` | Fondo general de la app |
| `--color-neutral-100` | `#F1F1F5` | Hover de filas, encabezados de tabla |
| `--color-neutral-200` | `#E4E4EA` | Bordes de cards, divisores |
| `--color-neutral-300` | `#D1D1DA` | Bordes marcados, botón secundario |
| `--color-neutral-400` | `#A9A9B6` | Elementos deshabilitados |
| `--color-neutral-500` | `#7E7E8C` | Placeholders, íconos secundarios, borde de inputs |
| `--color-neutral-600` | `#5F5F6E` | Texto secundario |
| `--color-neutral-700` | `#464655` | Texto secundario con énfasis (poco uso) |
| `--color-neutral-800` | `#2F2F3B` | Superficies en modo oscuro |
| `--color-neutral-900` | `#1D1D27` | Texto principal |
| `--color-neutral-950` | `#121218` | Fondo general en modo oscuro |

### Semánticas: fondos, texto, bordes y acciones

| Variable | Valor | Uso |
|---|---|---|
| `--color-bg-canvas` | `var(--color-neutral-50)` | Fondo general, detrás de las cards |
| `--color-bg-surface` | `var(--color-white)` | Cards, tablas, paneles |
| `--color-bg-elevated` | `var(--color-white)` | Menús, popovers, modales, toasts (en oscuro se aclara) |
| `--color-bg-subtle` | `var(--color-neutral-100)` | Hover de filas, encabezados de tabla |
| `--color-bg-selected` | `var(--color-brand-50)` | Ítem activo del menú, fila seleccionada |
| `--color-bg-disabled` | `var(--color-neutral-100)` | Controles deshabilitados |
| `--color-text-primary` | `var(--color-neutral-900)` | Títulos, contenido, datos |
| `--color-text-secondary` | `var(--color-neutral-600)` | Labels, descripciones, metadatos |
| `--color-text-tertiary` | `var(--color-neutral-500)` | Placeholders y ayudas (no esencial) |
| `--color-text-disabled` | `var(--color-neutral-400)` | Texto deshabilitado |
| `--color-text-on-brand` | `var(--color-white)` | Texto sobre el botón principal |
| `--color-text-link` | `var(--color-brand-600)` | Links |
| `--color-text-selected` | `var(--color-brand-700)` | Texto de ítem activo sobre `bg-selected` |
| `--color-border-default` | `var(--color-neutral-200)` | Cards, divisores, tablas |
| `--color-border-strong` | `var(--color-neutral-300)` | Botón secundario, separaciones marcadas |
| `--color-border-input` | `var(--color-neutral-500)` | Inputs (≥ 3:1, visibles al sol en celular) |
| `--color-focus-ring` | `var(--color-brand-500)` | Anillo de foco (nunca eliminarlo) |
| `--color-action-primary` | `var(--color-brand-600)` | Botón principal |
| `--color-action-primary-hover` | `var(--color-brand-700)` | Hover (se oscurece, nunca se aclara) |
| `--color-action-primary-pressed` | `var(--color-brand-800)` | Presionado |
| `--color-action-danger` | `#DC2626` (= `--color-error-icon` claro) | Botón de peligro (solo en diálogos de confirmación) |
| `--color-action-danger-hover` | `#B91C1C` | Hover del botón de peligro |
| `--color-action-danger-pressed` | `#991B1B` (= `--color-error-text` claro) | Presionado del botón de peligro |
| `--color-overlay` | `rgba(18, 18, 24, 0.45)` | Fondo detrás de modales (neutral-950 al 45%) |

**Propuestas para estados de componentes** (pendientes de revisión, ver [Estados](#estados-de-componentes)):

| Variable | Valor | Uso |
|---|---|---|
| `--color-bg-pressed` | `var(--color-neutral-200)` | Botón secundario presionado |
| `--color-text-link-hover` | `var(--color-brand-700)` | Link en hover (+ subrayado) |
| `--color-border-input-hover` | `var(--color-neutral-600)` | Input y checkbox en hover |
| `--color-focus-halo` | `var(--color-brand-100)` | Halo de 3px del input con foco |

### Semánticas: avisos

Patrón: fondo muy claro, borde algo más intenso, texto oscuro del mismo tono, ícono en tono medio.

| Variable | Info | Éxito | Advertencia | Error |
|---|---|---|---|---|
| `--color-{tipo}-bg` | `#EFF6FF` | `#F0FDF4` | `#FFFBEB` | `#FEF2F2` |
| `--color-{tipo}-border` | `#BFDBFE` | `#BBF7D0` | `#FDE68A` | `#FECACA` |
| `--color-{tipo}-text` | `#1E40AF` | `#166534` | `#92400E` | `#991B1B` |
| `--color-{tipo}-icon` | `#2563EB` | `#16A34A` | `#D97706` | `#DC2626` |

`{tipo}` = `info`, `success`, `warning`, `error`. Ejemplo: `--color-warning-bg: #FFFBEB`.

**Toasts:** fondo `--color-neutral-900`, texto blanco, solo el ícono con el color del tipo.
En modo oscuro: fondo `--color-bg-elevated` con borde `--color-border-strong`.

### Semánticas: datos (gráficos)

Para las barras de los gráficos (por ahora, los resultados de una encuesta). No salen de la marca ni de los avisos: el violeta significa "acción" y los avisos comunican estados. El azul viene de la paleta de referencia de visualización de datos y está validado contra `--color-bg-surface` en los dos modos (contraste ≥ 3:1, banda de luminosidad y croma).

| Variable | Claro | Oscuro | Uso |
|---|---|---|---|
| `--color-dato-serie` | `#2A78D6` | `#3987E5` | La barra (el dato) |
| `--color-dato-pista` | `#CDE2FB` | `#0D366B` | El fondo de la barra (pista): un paso del mismo azul que se aleja del dato |

- **Una sola serie, un solo tono y sin leyenda:** el título de la pregunta dice qué se mide.
- **Las cifras van impresas en color de texto** (`--color-text-secondary`), nunca en el color del dato.
- **En oscuro la pista es más oscura que la barra:** con un tono cercano, una opción con 0 % parecía una barra llena.
- **Si un gráfico necesita varias series,** se agregan colores de la misma paleta de visualización en orden fijo, se validan y se documentan aquí antes de usarlos.

### Semánticas: riesgo

Los cuatro niveles de RN-16, con nivel = probabilidad × severidad (RN-15). Es el semáforo de las matrices de riesgo de SST (IPER, GTC 45): quien las usa lo lee sin leyenda.

| Variable | Valor | Nivel | Texto encima (`--color-riesgo-{nivel}-texto`) |
|---|---|---|---|
| `--color-riesgo-bajo` | `#22C55E` | Bajo (1–4) | `#1D1D27`, 7.3:1 |
| `--color-riesgo-medio` | `#FACC15` | Medio (5–9) | `#1D1D27`, 10.9:1 |
| `--color-riesgo-alto` | `#F97316` | Alto (10–14) | `#1D1D27`, 6.0:1 |
| `--color-riesgo-critico` | `#DC2645` | Crítico (15–25) | `#FFFFFF`, 4.8:1 |

- **Los mismos valores en claro y en oscuro,** también los de texto. El texto encima es fijo: no usa `--color-text-primary`, que se invierte en oscuro.
- **No se parecen a los avisos:**
  - medio es amarillo, no el ámbar de advertencia;
  - alto es naranja, que los avisos no usan;
  - crítico tira a carmesí, distinto del rojo de error (`#DC2626`).
- **Validación (validate_palette.js):**
  - Con visión normal, los cuatro se distinguen: el par más cercano, crítico y alto, está en ΔE 16.
  - Contra la superficie oscura (`#1D1D27`) todos pasan 3:1.
  - Contra el blanco, verde, amarillo y naranja no llegan a 3:1, así que siempre llevan texto y separación.
  - En deuteranopia, verde y naranja quedan en ΔE 6.2: ningún semáforo pasa esa prueba.
- **Por eso el color de riesgo nunca va solo:** siempre se muestra con el nombre del nivel y el número.
- **Dónde se usa:** solo en la etiqueta de riesgo y en el mapa de calor (ver Estados de componentes). Nunca en botones, fondos de página ni texto.

### Reglas de color

1. Un solo botón principal (violeta) por pantalla o sección; el resto, secundarios.
2. El violeta significa "acción" o "estás acá". Nunca decora.
3. La marca nunca comunica estados ni riesgo.
4. Avisos y riesgo no se personalizan por empresa.
5. Contraste mínimo WCAG AA: 4.5:1 en texto, 3:1 en íconos y bordes de controles.

---

## Tipografía

**Inter** para toda la interfaz. Montserrat queda, como mucho, para logo y material comercial.

### Variables base

| Variable | Valor |
|---|---|
| `--font-family-sans` | `'Inter', system-ui, sans-serif` |
| `--font-weight-regular` | `400` |
| `--font-weight-medium` | `500` |
| `--font-weight-semibold` | `600` |
| `--font-size-xs` | `12px` |
| `--font-size-sm` | `14px` |
| `--font-size-md` | `16px` |
| `--font-size-lg` | `20px` |
| `--font-size-xl` | `24px` |
| `--font-size-2xl` | `30px` |
| `--font-size-3xl` | `40px` (solo la landing: Portada en tablet y títulos de sección) |
| `--font-size-4xl` | `56px` (solo Portada en escritorio; agregado el 30-11-2026) |

No se usan bold (700) ni light (300).

### Estilos de texto

Se nombran por función, no por tamaño.

| Estilo | Tamaño / interlineado | Peso | Uso |
|---|---|---|---|
| Portada | 56 / 64 | Semibold | Solo el título de la portada de la landing: 56/64 desde 1024 px, 40/48 en tablet y Display (30/36) en celular. Agregado el 28-11-2026; 56 px desde el 30-11-2026 |
| Título de landing | 40 / 48 | Semibold | Títulos de sección de la landing (30/36 en tablet, 24/32 en celular). 30-11-2026 |
| Display | 30 / 36 | Semibold | KPIs grandes |
| Título 1 | 24 / 32 | Semibold | Título de página (20/28 en celular) |
| Título 2 | 20 / 28 | Semibold | Secciones |
| Título 3 | 16 / 24 | Semibold | Títulos de cards y modales |
| Cuerpo grande | 16 / 24 | Regular | Textos largos; texto largo en celular |
| **Cuerpo** | **14 / 20** | **Regular** | **Texto base de la app** |
| Label | 14 / 20 | Medium | Botones, labels de formulario |
| Caption | 12 / 16 | Regular | Fechas, metadatos, ayudas |

### Reglas tipográficas

- Inputs en celular: texto de **16px como mínimo** (si no, iPhone hace zoom).
- Números tabulares en tablas, KPIs y fechas (`font-variant-numeric: tabular-nums`).
- Largo de línea máximo de 60–80 caracteres en textos largos.
- Títulos grandes con espaciado entre letras levemente negativo (−1% / −2%).
- Interlineados siempre múltiplos de 4px.

---

## Espaciado

Unidad base **4px**. Solo estos valores; los saltos son intencionales.

| Variable | Valor | Uso típico |
|---|---|---|
| `--space-1` | `4px` | Ícono y su texto |
| `--space-2` | `8px` | Label e input; elementos muy relacionados |
| `--space-3` | `12px` | Padding interno de inputs y celdas |
| `--space-4` | `16px` | Entre campos; padding de botones |
| `--space-6` | `24px` | Padding de cards; entre grupos |
| `--space-8` | `32px` | Entre secciones |
| `--space-12` | `48px` | Entre bloques grandes |
| `--space-16` | `64px` | Márgenes amplios (login, pantallas vacías) |

**Principio de proximidad:** el espacio dentro de un grupo siempre es menor que el espacio entre grupos.

### Layout

| | Celular | Tablet | Escritorio |
|---|---|---|---|
| Columnas | 4 | 8 | 12 |
| Margen lateral | 16px | 24px | 32px |
| Separación entre columnas | 16px | 16px | 24px |

| Variable | Valor | Uso |
|---|---|---|
| `--layout-max-width` | `1280px` | Ancho máximo de pantallas generales |
| `--layout-max-width-narrow` | `720px` | Formularios y documentos |
| `--layout-sidebar-width` | `240px` | Menú lateral en escritorio y panel del menú en celular (§ Layouts y navegación) |

#### Espacios de seguridad

Cada pantalla deja siempre el mismo espacio arriba, a los lados y abajo. Lo aplica el contenedor
general (`.pagina` en `AppLayout`); las páginas **no** agregan su propio padding superior. Se ajustan
solo en `theme.css`.

| Variable | Celular | Tablet (≥640px) | Escritorio (≥1024px) | Uso |
|---|---|---|---|---|
| `--layout-gutter` | `16px` | `24px` | `32px` | Margen lateral (y de la barra fija de Volver) |
| `--layout-space-top` | `24px` | `32px` | `32px` | Aire sobre el primer elemento (Volver o encabezado) |
| `--layout-space-bottom` | `48px` | `48px` | `48px` | Aire bajo el último elemento |
| `--safe-top/right/bottom/left` | `env(safe-area-inset-*)` | | | Notch, barra de estado y barra de gestos; se suman a lo anterior (requiere `viewport-fit=cover`) |

El área segura también se suma en lo fijo a los bordes: la barra de Volver (arriba), la hoja inferior
del diálogo y de la lista con búsqueda (abajo) y el modal a pantalla completa en celular (arriba y abajo).

### Tamaños de componentes

| Variable | Valor | Uso |
|---|---|---|
| `--control-height` | `36px` | Botones e inputs en escritorio |
| `--control-height-touch` | `44px` | Botones e inputs en celular (mínimo táctil) |
| `--table-row-height` | `44px` | Filas de tabla |

Una sola densidad en el primer entregable.

---

## Radios

Rango 4–8px: profesional y equilibrado.

| Variable | Valor | Uso |
|---|---|---|
| `--radius-sm` | `4px` | Badges, checkboxes, tags |
| `--radius-md` | `6px` | Botones, inputs, selects |
| `--radius-lg` | `8px` | Cards, paneles, tablas |
| `--radius-xl` | `12px` | Modales, popovers, menús desplegables |
| `--radius-full` | `9999px` | Avatares, pills, toggles |

- Más grande el elemento, más radio.
- Esquinas anidadas: el radio interior es menor que el exterior.
- Bottom sheets en celular: 16px solo en las esquinas superiores.

---

## Bordes

| Variable | Valor | Uso |
|---|---|---|
| `--border-width` | `1px` | Todos los bordes |
| `--focus-ring-width` | `2px` | Anillo de foco |
| `--focus-ring-offset` | `2px` | Separación del anillo respecto del elemento |

Los colores de borde son las semánticas `--color-border-*` y `--color-focus-ring`.

---

## Sombras (elevación)

La sombra significa "esto está por encima del resto", no decora. Tono `#1D1D27`
(neutral-900) con baja opacidad, nunca negro puro. **Bordes antes que sombras.**

| Variable | Valor | Uso |
|---|---|---|
| — (nivel 0) | sin sombra, solo borde | Cards, tablas, paneles |
| `--shadow-1` | `0 1px 2px rgba(29, 29, 39, 0.06)` | Card clickeable en hover, encabezado fijo |
| `--shadow-2` | `0 4px 12px rgba(29, 29, 39, 0.10)` | Menús, popovers, tooltips |
| `--shadow-3` | `0 2px 6px rgba(29, 29, 39, 0.08), 0 16px 32px rgba(29, 29, 39, 0.18)` | Modales, toasts (dos capas) |

---

## Íconos

Librería **Lucide**, con trazo de **1.5px** en todos los tamaños (el de Lucide por defecto, 2, se ve
pesado junto a Inter 400).

| Tamaño | Uso |
|---|---|
| 16px | Junto a texto de 14px: botones, inputs, badges, avisos, toasts |
| 20px | Menú lateral y botones de solo ícono |
| 32px | Pantallas vacías |

- **Color:** el del texto que acompaña (`currentColor`); en avisos y toasts, `--color-{tipo}-icon`.
- **Separación del texto:** `--space-1` en badges; `--space-2` en botones y menú.
- **Nunca comunica solo:** siempre va con texto. Un estado o un riesgo no se distingue solo por ícono ni por color.
- **Botón de solo ícono:** con etiqueta accesible y tooltip; su área sigue `--control-height` (36px) y `--control-height-touch` (44px en celular).

---

## Modo oscuro

**Alcance:** valores definidos ahora; se lanza después del primer entregable.
**Quién lo elige:** cada usuario (no la empresa): claro, oscuro o "igual que mi dispositivo" (por defecto).

No cambia ninguna decisión: primitivas, tipografía, espaciado, radios y componentes son los mismos.
Solo cambia **a qué tono apunta cada variable semántica**. En Figma, cada variable lleva sus dos
valores como **modos** (Claro / Oscuro).

**Regla:** toda variable semántica nueva se define en los dos modos a la vez.

### Principios

- Ni fondo negro puro ni texto blanco puro.
- **La elevación se invierte:** lo más elevado es más claro (canvas 950 → card 900 → menú/modal 800).
  Las sombras casi no se ven sobre fondo oscuro, así que la superficie hace el trabajo.
- **El botón principal es igual en ambos modos**: el color exacto de cada empresa se ve igual.
- Los tonos de marca para texto (links, ítem activo) se aclaran para leerse sobre fondo oscuro.
- Dentro de superficies elevadas (menús, modales: neutral-800), el hover usa `--color-bg-pressed`
  (neutral-700), porque `--color-bg-subtle` coincide con el fondo elevado.

### Fondos, texto y bordes

| Variable | Claro | Oscuro |
|---|---|---|
| `--color-bg-canvas` | neutral-50 | neutral-950 |
| `--color-bg-surface` | white | neutral-900 |
| `--color-bg-elevated` | white | neutral-800 |
| `--color-bg-subtle` | neutral-100 | neutral-800 |
| `--color-bg-pressed` | neutral-200 | neutral-700 |
| `--color-bg-disabled` | neutral-100 | neutral-800 |
| `--color-text-primary` | neutral-900 | neutral-50 |
| `--color-text-secondary` | neutral-600 | neutral-400 |
| `--color-text-tertiary` | neutral-500 | neutral-500 |
| `--color-text-disabled` | neutral-400 | neutral-600 |
| `--color-border-default` | neutral-200 | neutral-800 |
| `--color-border-strong` | neutral-300 | neutral-700 |
| `--color-border-input` | neutral-500 | neutral-500 |
| `--color-border-input-hover` | neutral-600 | neutral-400 |
| `--color-overlay` | neutral-950 al 45% | negro al 60% |

### Marca

| Variable | Claro | Oscuro |
|---|---|---|
| `--color-action-primary` / `-hover` / `-pressed` | brand 600 / 700 / 800 | **igual** |
| `--color-text-on-brand` | white | **igual** |
| `--color-text-link` | brand-600 | brand-300 |
| `--color-text-link-hover` | brand-700 | brand-200 |
| `--color-bg-selected` | brand-50 | brand-900 |
| `--color-text-selected` | brand-700 | brand-200 |
| `--color-focus-ring` | brand-500 | brand-400 |
| `--color-focus-halo` | brand-100 | brand-900 |

### Avisos

El patrón se invierte: fondo muy oscuro del mismo tono, texto claro.

| Variable | Info | Éxito | Advertencia | Error |
|---|---|---|---|---|
| `--color-{tipo}-bg` | `#172554` | `#052E16` | `#451A03` | `#450A0A` |
| `--color-{tipo}-border` | `#1E3A8A` | `#14532D` | `#78350F` | `#7F1D1D` |
| `--color-{tipo}-text` | `#BFDBFE` | `#BBF7D0` | `#FDE68A` | `#FECACA` |
| `--color-{tipo}-icon` | `#60A5FA` | `#4ADE80` | `#FBBF24` | `#F87171` |

El botón de peligro (`--color-action-danger` / `-hover` / `-pressed`) es **igual** en ambos modos.

### Datos

| Variable | Claro | Oscuro |
|---|---|---|
| `--color-dato-serie` | `#2A78D6` | `#3987E5` |
| `--color-dato-pista` | `#CDE2FB` | `#0D366B` |

### Sombras

Misma forma, con negro y más opacidad:

| Variable | Oscuro |
|---|---|
| `--shadow-1` | `0 1px 2px rgba(0, 0, 0, 0.30)` |
| `--shadow-2` | `0 4px 12px rgba(0, 0, 0, 0.40)` |
| `--shadow-3` | `0 2px 6px rgba(0, 0, 0, 0.30), 0 16px 32px rgba(0, 0, 0, 0.55)` |

### Riesgo

Los mismos valores que en claro, incluido el color del texto encima (ver "Semánticas: riesgo"). No hay variantes suaves: la etiqueta de riesgo es neutra y solo su cuadrado lleva el color, así que no necesita versión oscura.

---

## Estados de componentes

Los marcados con **(P)** son propuestas pendientes de revisión.

**Foco (teclado), común a todos:** anillo de 2px `--color-focus-ring`, separado 2px
(`--focus-ring-width`, `--focus-ring-offset`). En inputs, en lugar del anillo: borde
`--color-focus-ring` + halo de 3px `--color-focus-halo` (P). En ítems de menú, contorno interno.

**Deshabilitado, común a todos:** fondo `--color-bg-disabled`, texto `--color-text-disabled`,
borde `--color-border-default` (si tiene), cursor no permitido.

| Componente | Por defecto | Hover | Presionado / activo | Otros |
|---|---|---|---|---|
| Botón primario | fondo `--color-action-primary`, texto `--color-text-on-brand` | `--color-action-primary-hover` | `--color-action-primary-pressed` | Cargando (P): mismo fondo, spinner + texto en gerundio, no clickeable |
| Botón secundario | fondo `--color-bg-surface`, borde `--color-border-strong`, texto `--color-text-primary` | fondo `--color-bg-subtle` | fondo `--color-bg-pressed` (P) | — |
| Botón de peligro | fondo `--color-action-danger`, texto blanco (4.8:1) | `--color-action-danger-hover` | `--color-action-danger-pressed` | Solo en diálogos de confirmación; no se personaliza por empresa |
| Link | `--color-text-link` | `--color-text-link-hover` + subrayado (P) | — | — |
| Input | borde `--color-border-input`, placeholder `--color-text-tertiary` | borde `--color-border-input-hover` (P) | — | Error: borde `--color-error-icon` + mensaje con ícono en `--color-error-text` |
| Checkbox | borde `--color-border-input`, caja 16px, `--radius-sm` | borde `--color-border-input-hover` | Marcado: fondo `--color-action-primary`, tilde `--color-text-on-brand` | Área tocable ≥ 44px en celular |
| Radio | fondo `--color-bg-surface`, borde `--color-border-input`, círculo 16px, `--radius-full` | borde `--color-border-input-hover` | Seleccionado: fondo `--color-action-primary`, punto central 6px `--color-text-on-brand` | Texto Cuerpo a `--space-2`; el texto también selecciona. Área tocable ≥ 44px en celular |
| Área de texto | igual que el input; padding `--space-3` | igual que el input | — | Mínimo 3 líneas (~80px), crece hasta ~8 y luego desplaza; sin tirador. Contador opcional (ver abajo). Excepción: el editor de documento (ver § Editor de documento) |
| Ítem de menú | texto `--color-text-secondary` | fondo `--color-bg-subtle`, texto `--color-text-primary` | Seleccionado: fondo `--color-bg-selected`, texto `--color-text-selected` | — |
| Fila de tabla | fondo `--color-bg-surface` | fondo `--color-bg-subtle` | Seleccionada: fondo `--color-bg-selected` | En celular, las columnas secundarias se ocultan y su dato (por ejemplo, rol y estado) baja debajo del dato principal, para que la acción de la fila quede a la vista sin desplazar la tabla |
| Card clickeable | borde `--color-border-default`, sin sombra | `--shadow-1` + borde `--color-border-strong` | — | — |

Badges, avisos y toasts no son interactivos: tienen variantes por tipo, no estados.

### Controles de selección y área de texto

- **Radio y checkbox se ven de la misma familia:** el seleccionado es relleno de marca con la marca
  interior en `--color-text-on-brand`, así funciona también con la personalización por empresa.
- **Opciones siempre en columna,** una debajo de otra, con `--space-3` entre ellas, aunque sean
  dos cortas ("Sí / No").
- **Error de grupo:** las opciones no se ponen rojas. El mensaje va una sola vez debajo del grupo,
  igual que el error del input (ícono + `--color-error-text`). Vale para radios y checkboxes.
- **Contador del área de texto** (solo si hay límite): "120 / 500" siempre visible, abajo a la derecha
  (a la derecha de la ayuda o del error), Caption en `--color-text-tertiary` con cifras tabulares; al
  pasarse, `--color-error-text`.
- **Contador de largo exacto** (RTN 14, DNI 13): "12 / 14" con el mismo estilo. Cuenta solo los dígitos
  (los guiones y espacios no cuentan); completo pasa a `--color-text-secondary`; si sobra, `--color-error-text`.
  Con pasaporte (sin largo fijo) no se muestra.
- **Inputs de una línea con máximo** (nombres, títulos, razón social): sin contador. Si se pasa, basta
  el mensaje de error del campo.
- **Lectores de pantalla:** el contador se asocia al campo (`aria-describedby`) y solo se anuncia al
  llegar al límite o pasarse, no en cada tecla.
- **Celular:** el área de texto usa 16px, como el input, para evitar el zoom del iPhone.

### Select

**Cerrado:** igual que el input (`--control-height`, borde `--color-border-input`, `--radius-md`,
padding `--space-3`, mismos estados). Ícono `chevron-down` 16px a la derecha en
`--color-text-secondary`; sin valor, "Selecciona…" en `--color-text-tertiary`.

**Lista abierta:**

| Parte | Decisión |
|---|---|
| Contenedor | `--color-bg-elevated`, borde `--color-border-default`, `--radius-xl`, `--shadow-2`; a 4px del campo y con su mismo ancho |
| Opción | 36px de alto (44px en celular), padding `--space-3`, Cuerpo |
| Hover / teclado | Fondo `--color-bg-subtle` |
| Seleccionada | Texto `--color-text-selected` + check 16px a la derecha; sin fondo de marca |
| Alto máximo | ~8 opciones, luego desplaza |

- **Pocas opciones → radios:** con 5 o menos opciones que conviene ver juntas, se usan radios en vez de select.
- **Excepción: el control se repite por fila.** En un editor donde cada elemento lleva el mismo control (el tipo de respuesta de cada pregunta de una encuesta), se usa select aunque haya 5 opciones o menos: repetir los radios en cada fila alarga la pantalla y esconde lo que se edita.
- **Búsqueda:** desde ~10 opciones la lista lleva un campo de búsqueda arriba (peligros, responsables, rubros).
- **Celular:** la lista se abre como hoja inferior (radio de 16px solo arriba), no como desplegable flotante.

### Modal

| Parte | Decisión |
|---|---|
| Fondo de pantalla | `--color-overlay` |
| Caja | `--color-bg-elevated`, `--radius-xl`, `--shadow-3`, padding `--space-6` |
| Ancho | Chico 400px (confirmaciones), mediano 560px (formularios). Lo que no cabe va en pantalla propia |
| Encabezado | Título 3 a la izquierda; cerrar (ícono `x` 20px) a la derecha |
| Pie | Acciones a la derecha: secundaria y luego principal. En celular, apiladas a todo el ancho, principal arriba |
| Contenido largo | Encabezado y pie fijos; solo desplaza el medio |
| Teclado | Esc cierra; el foco queda dentro y al cerrar vuelve al botón que lo abrió |
| Clic fuera | Cierra solo si no hay cambios sin guardar |
| Celular | El modal de formulario ocupa toda la pantalla |

### Diálogo de confirmación

Para acciones que no se deshacen o quitan acceso (dar de baja o suspender un vínculo, cerrar una
encuesta, suspender una empresa).

- **Título:** pregunta con la acción y el objeto ("¿Dar de baja a Ana López?").
- **Texto:** la consecuencia en una línea ("Ya no podrá entrar a Norvia en esta empresa.").
- **Botones:** "Cancelar" + verbo concreto ("Dar de baja"), nunca "Aceptar". Si la acción es de
  peligro, el botón usa `--color-action-danger` y el foco empieza en "Cancelar".
- **No se cierra con clic fuera.** En celular sale como hoja inferior.
- **Centrado** (28-11-2026): título, texto y botones van centrados, a diferencia del pie de los modales de formulario
  (§ Modal), que alinea las acciones a la derecha. Vale para todos los diálogos de confirmación.

**Salir sin enviar:** si un formulario tiene datos escritos y se navega a otra pantalla dentro de Norvia (menú,
"Volver", campana, "Cancelar"), se confirma antes con este diálogo. Al recargar o cerrar la pestaña avisa el navegador.

| Formulario | Título | Texto | Botón |
|---|---|---|---|
| Responder una encuesta | ¿Salir sin enviar tus respuestas? | Lo que respondiste en esta encuesta se pierde. | Salir sin enviar (peligro) |
| Reportar un evento | ¿Salir sin enviar el reporte? | Lo que escribiste se pierde. | Salir sin enviar (peligro) |
| Editar un borrador (§ Editor de documento) | ¿Salir sin guardar los cambios? | Lo que cambiaste en el borrador se pierde. | Salir sin guardar (peligro) |

### Volver (navegación de regreso)

El regreso a la pantalla anterior queda siempre a la mano: arriba de la página y, al desplazar, en una
barra fija.

| Parte | Decisión |
|---|---|
| Cuándo | Solo en pantallas de nivel 2 o más (detalles, formularios, subpantallas). Las pantallas del menú (nivel 1) no lo llevan: el menú ya está a la vista (§ Layouts y navegación) |
| Link en su lugar | Ícono `arrow-left` 16px + "Volver a {destino}" (Label, `--color-text-link`), `--space-1` entre ícono y texto. Primer elemento de la página |
| Destino | **La pantalla anterior** (como "atrás" del navegador), nombrada: si se llegó a los resultados desde un riesgo, "Volver al riesgo". Si no hay pantalla anterior (se entró por URL), es de la otra zona (con/sin sesión) o es la misma pantalla (tras guardar un formulario), se usa la pantalla padre fija |
| Barra fija | Aparece cuando el link sale de la vista: pegada arriba, alto `--control-height` (44px en celular) más `--space-2` arriba y abajo (y el área segura del dispositivo), fondo `--color-bg-surface`, borde inferior `--color-border-default`, `--shadow-1` (encabezado fijo). El contenido se alinea al mismo ancho que la página |
| Contenido de la barra | El mismo link + "·" + título de la página en Cuerpo `--color-text-secondary`, truncado con elipsis. En celular el título se oculta si no cabe |
| Animación | Aparece con fundido y desplazamiento de 120ms; sin animación con reducción de movimiento |
| Capas | Encima del contenido y debajo de las listas desplegables (z 20 < 30); modales y diálogos siempre encima |
| Al volver | La pantalla anterior vuelve a la posición de desplazamiento en que se dejó |
| Accesibilidad | Mientras está oculta, la barra es `aria-hidden` e `inert` (no recibe foco) |

- **Texto:** siempre "Volver a {destino}" en minúscula, con el nombre de la pantalla en el menú y su artículo:
  "Volver a encuestas", "Volver a mis encuestas", "Volver a la encuesta", "Volver a la matriz de riesgos",
  "Volver al plan de trabajo", "Volver al riesgo".
- **Un solo nombre por pantalla:** el texto sale de la lista única de pantallas (§ Layouts y navegación), tanto para la
  pantalla anterior como para la pantalla padre. Una pantalla sin texto en la lista (un formulario ya guardado, como
  Editar borrador) no se nombra: "Volver" usa la pantalla padre.
- **En el layout de sesión,** la barra fija empieza a la derecha del menú lateral y se alinea con el contenido.
- **Solo regreso por ahora:** la barra no lleva acciones de la pantalla. Si más adelante se agregan,
  se documentan aquí (un solo botón principal, regla de color 1).

### Badges de estado

Cada color significa siempre lo mismo, sea cual sea la entidad. No hay badge de marca: la marca no
comunica estados; una etiqueta que no sea un estado usa el neutro.

| Color | Significa | Variables |
|---|---|---|
| Neutro | Sin empezar o fuera de uso | `--color-bg-subtle` / `--color-text-secondary` |
| Info | En curso | `--color-info-*` |
| Éxito | Vigente, activo o completado | `--color-success-*` |
| Advertencia | Necesita atención | `--color-warning-*` |
| Error | Algo salió mal o se pasó la fecha | `--color-error-*` |

| Entidad | Neutro | Info | Éxito | Advertencia | Error |
|---|---|---|---|---|---|
| Empresa | Inactiva | — | Activa | Suspendida | — |
| Vínculo | De baja | — | Activo | Suspendido | — |
| Encuesta | Borrador · Cerrada | Publicada | — | — | — |
| Peligro sugerido | Por revisar · Descartado | — | En la matriz | — | — |
| Riesgo | — | — | — | Sin control (alto o crítico sin controles, RN-19) | — |
| Control | Propuesto | — | Implementado | — | — |
| Tarea del plan | Pendiente · Cancelada | En progreso | Completada | — | Vencida |
| Accidente | Cerrado · Descartado | En investigación | — | Abierto | Grave (junto al estado) |
| Política o procedimiento | Borrador · Reemplazada | — | Vigente | — | — |

- **Accidente cerrado es neutro,** no éxito: que termine el caso no es una buena noticia.
- **"Grave" no es un estado:** es una marca del reporte (HU-047) que va junto al badge de estado, en error, para que
  un evento grave se distinga en la lista sin abrirlo.
- **"Vencida" no es un estado guardado:** es una tarea pendiente o en progreso con la fecha límite
  pasada. Se muestran dos badges ("En progreso" + "Vencida") para no perder el estado.

### Campo de contraseña

| Parte | Decisión |
|---|---|
| Caja | Igual que el input, con un botón de solo ícono a la derecha, dentro de la caja |
| Botón | `eye` 16px ("Mostrar contraseña") o `eye-off` ("Ocultar contraseña"); 36px (44px en celular), `--color-text-secondary`. Etiqueta accesible, tooltip y `aria-pressed` |
| Comportamiento | Muestra u oculta solo ese campo; no envía el formulario. Arranca oculta |
| Navegador | Se oculta el botón propio de Edge para no tener dos |

- **Todos los campos de contraseña lo llevan** (login, activar cuenta, cambiar y restablecer): lo pone
  `CampoTexto` con `type="password"`.

### Elegir cómo entrar (pantalla previa de login y registro)

Antes del formulario hay una pantalla corta para elegir el método. Vale igual para **iniciar sesión** y para **registrar la empresa**; solo cambian el título y el texto de los botones ("Iniciar sesión…" / "Registrarme…").

| Parte | Decisión |
|---|---|
| Orden | 1) botón secundario "Continuar con Microsoft"; 2) separador "o"; 3) botón primario "Continuar con correo" (el flujo de siempre) |
| Botón de Microsoft | Botón **secundario** (fondo `--color-bg-surface`, borde `--color-border-strong`, texto `--color-text-primary`) con el logo oficial de Microsoft de 16px a la izquierda y `--space-2` de separación. No se pinta con el color de marca |
| Logo | Es una imagen con los colores de Microsoft, no un ícono ni una variable del sistema; se usa sin modificar, igual en claro y oscuro. Es la única excepción a "solo variables semánticas" (los colores de un logo ajeno no se tocan ni se personalizan por empresa) |
| Un solo primario | Se respeta la regla de color 1: "Continuar con correo" es el único violeta de la pantalla, aunque quede debajo de los botones de proveedores |
| Separador | Línea `--color-border-default` con el texto "o" en `--color-text-tertiary`, centrado; `--space-4` arriba y abajo |
| Ancho | Los dos botones al mismo ancho (columna de formulario), altura `--control-height` (44px en celular) |
| Cargando | Tras elegir Microsoft se pasa a su página; al volver, el botón muestra el estado Cargando mientras la API valida la identidad |
| Al volver de Microsoft | **Con cuenta vinculada:** sigue a pedir la empresa si hace falta. **Sin cuenta:** formulario de registro con el correo en un input deshabilitado (`--color-bg-disabled`, con candado 16px y texto "Viene de tu cuenta de Microsoft") y los nombres prellenados y editables. **Cuenta existente:** nombres de solo lectura (RN-85) |
| Error | Si Microsoft cancela o falla, aviso de error (`--color-error-*`) sobre los botones y se puede reintentar o usar el correo |

- **Correo bloqueado ≠ deshabilitado sin explicación:** siempre lleva el texto de ayuda que dice de dónde viene.
- **Sin contraseña:** en el formulario de registro con Microsoft no aparece el campo de contraseña.
- **Microsoft es el único proveedor hoy;** si se suma Google, va como otro botón secundario justo debajo del de Microsoft, con su logo, antes del separador.

### Layouts y navegación

Cómo se ordena cada pantalla y cómo se llega a ella. Decidido el 27-11-2026 (rediseño de navegación, lote 1).

**Tres layouts:**

| Layout | Para | Qué tiene |
|---|---|---|
| Público | Registro, login, activación, contraseña, acceso del equipo y el 404 sin sesión | Barra de 60 px (`--control-height-touch` + `--space-2` arriba y abajo) con "Norvia", que lleva a la landing, y la columna de la página centrada. **Excepción:** la landing (`/`) usa su propia barra y franjas de borde a borde (§ Landing) |
| Empresa | Los cuatro roles de empresa | Menú lateral con la empresa, el rol y la campana arriba, el menú del rol y la cuenta abajo |
| Plataforma | Staff de Norvia | El mismo marco, con "Plataforma Norvia" en lugar de la empresa y sin campana |

- **Escritorio (≥1024 px):** menú lateral fijo de `--layout-sidebar-width`; cada pantalla se centra en el área a la
  derecha del menú. Las listas usan hasta `--layout-max-width` y los formularios y detalles,
  `--layout-max-width-narrow`. La barra fija de "Volver" se centra igual. (28-11-2026: antes el contenido se alineaba a
  la izquierda para que el título no cambiara de lugar, pero en pantallas anchas dejaba un espacio vacío grande a la
  derecha.)
- **Celular y tablet:** barra superior de una fila con el botón del menú (`menu` 20 px), la empresa y el rol, y la
  campana. No queda fija, para no sumarse a la barra de "Volver". El menú se abre en un panel (§ Menú lateral). Si la
  empresa tiene logo (HU-121), el logo va a 24 px de alto (hasta 120 px de ancho) en lugar del nombre.
- **La landing con sesión iniciada** lo dice ("Ya entraste a {empresa} como {rol}") y ofrece "Ir a mi inicio" en lugar
  de registrar o iniciar sesión.

**Niveles de pantalla:**

| Nivel | Qué es | "Volver" | Menú |
|---|---|---|---|
| 1 | Un destino del menú (y Notificaciones, cuya entrada es la campana) | No lleva | Marca su ítem |
| 2 o más | Detalle, formulario o subpantalla | Primer elemento de la página (§ Volver) | Sigue marcando el módulo al que pertenece |

- **Sin migas de pan:** la profundidad máxima es 3 (lista, detalle, subpantalla). El menú dice el módulo y "Volver" el
  paso anterior.
- **Lista única de pantallas** (ruta, nombre y texto de "Volver"): de ella salen el título de la pestaña
  ("{nombre} · Norvia"), los textos de "Volver" y, junto con el menú, el ítem marcado. Una pantalla nueva se agrega a
  la lista además de a las rutas.
- **Títulos:** en el nivel 1, el título de la página es el nombre del ítem del menú. En el nivel 2, el elemento ("Cortes
  con herramientas") o la acción ("Agregar una persona").
- **Acción principal:** una por pantalla, a la derecha del título; en celular, debajo del título a todo el ancho. En
  las listas, la acción de crear es el botón principal si el rol puede usarla.
- **Formularios:** "Cancelar" (link) lleva al mismo destino que "Volver".

**Menú por rol:**

| Rol | Destinos |
|---|---|
| Encuestado | Inicio, Mis encuestas, Políticas y procedimientos, Reportar un evento |
| Colaborador | Inicio, Mis tareas, Mis encuestas, Políticas y procedimientos, Reportar un evento |
| Responsable SST | Inicio, Panel de avance · **Gestión SST:** Encuestas, Matriz de riesgos, Plan de trabajo, Eventos, Documentos · **Para mí:** Mis tareas, Mis encuestas, Políticas y procedimientos, Reportar un evento · **Empresa:** Perfil de la empresa, Auditoría |
| Administrador de empresa | Igual que el Responsable SST, y **Empresa:** Personas, Perfil de la empresa, Auditoría |
| Staff de plataforma | Inicio, Empresas, Catálogos (sus secciones siguen en la § Navegación de sección) |

- **Panel de avance** (28-11-2026): justo debajo de Inicio, en el bloque sin rótulo, con el ícono `gauge`. Solo lo tienen el
  admin y el Responsable SST. No va en Gestión SST porque, como Inicio, es una vista de conjunto, no un módulo que se opera.
- **Grupos solo si hacen falta:** con cinco destinos o menos el menú va sin rótulos.
- **Notificaciones no es un ítem:** la campana queda siempre a la vista, junto a la empresa.
- **El menú solo muestra:** cada ruta la protege además su rol en el router y el permiso en el backend.

### Menú lateral

| Parte | Decisión |
|---|---|
| Contenedor | `--color-bg-surface`, borde derecho `--color-border-default`, alto de la pantalla y fijo al desplazar |
| Identidad | Arriba, con `--space-4` de padding y borde inferior: "Norvia" (Caption `--color-text-secondary`), la empresa o "Plataforma Norvia" (Cuerpo Semibold, hasta dos líneas) y el rol (Caption). A la derecha, la campana. Si la empresa tiene logo (HU-121), el logo reemplaza "Norvia": hasta 32 px de alto y 160 px de ancho, alineado a la izquierda; el nombre sigue escrito |
| Grupo | Rótulo en Caption Medium `--color-text-tertiary`; `--space-4` entre grupos y `--space-1` entre ítems |
| Ítem | Ícono de 20 px + nombre (Label); estados de "Ítem de menú" (§ Estados de componentes). Alto `--control-height` (`--control-height-touch` en el panel) |
| Actual | `aria-current`: `page` en la propia pantalla y `true` en sus pantallas internas. Los dos se ven igual (`--color-bg-selected`, `--color-text-selected`). El ítem actual es el de la ruta más larga que contiene a la pantalla: "/eventos/reportar" marca "Reportar un evento", no "Eventos" |
| Panel (celular) | El mismo contenido en un panel modal desde la izquierda: `--color-bg-elevated`, `--shadow-3`, fondo `--color-overlay`. En la identidad, el botón de cerrar (`x` 20 px) en lugar de la campana. Se cierra con Esc, al tocar el fondo o al elegir un destino; el foco vuelve al botón del menú |

### Menú de cuenta

Al pie del menú lateral (y del panel), con borde superior: un ítem con el ícono `circle-user-round` 20 px, el correo
(truncado) y `chevron-up` 16 px.

- **Al abrirlo** se despliega hacia arriba, como la lista del select (`--color-bg-elevated`, `--radius-xl`,
  `--shadow-2`): el rol en Caption, "Cambiar contraseña" (o "Agregar contraseña" si la cuenta se creó con Microsoft) y
  "Cerrar sesión".
- **Teclado:** el foco pasa a la primera opción; Esc lo cierra y devuelve el foco al botón. Dentro del panel de celular,
  Esc cierra primero este menú y después el panel.
- **Por qué aquí:** la cuenta se usa poco; en el encabezado ocupaba el mismo espacio que el trabajo y, en celular, dos
  filas.

### Inicio

Lo que cada persona tiene pendiente, con un toque para atenderlo (decidido el 28-11-2026, lote 2). Los módulos están en
el menú, no en el inicio.

| Parte | Decisión |
|---|---|
| Encabezado | Título 1 "Inicio" y "Lo que tienes pendiente en {empresa}." en Cuerpo `--color-text-secondary` |
| Encuesta por responder | Card destacada con el único botón principal del inicio: "Responder ahora" abre esa encuesta; con varias, "Ver mis encuestas". Lleva la línea "Tus respuestas son anónimas: nadie sabe qué respondiste." |
| Fila de pendiente | Ícono del módulo (20 px, `--color-text-secondary`), nombre (Label), detalle con las cifras (Cuerpo secundario), badge si corresponde y `chevron-right` 16 px en `--color-text-tertiary`. Alto mínimo 64 px (`--space-16`). Toda la fila es el link; hover `--color-bg-subtle`, como una fila de tabla |
| Lista | Filas en una sola card (`--color-bg-surface`, borde `--color-border-default`, `--radius-lg`) con divisores. Para la gestión, dos grupos con Título 3: "Para ti" (tareas, notificaciones) y "En la empresa" (plan, matriz, eventos, documentos) |
| Orden | Lo que no cargó, lo vencido (badge de error), lo que necesita atención (advertencia), lo demás y las notificaciones |
| Celular | El badge baja debajo del detalle; la flecha sigue a la derecha |

**Qué filas hay:**

| Fila | Quién | Aparece cuando | Badge |
|---|---|---|---|
| Mis tareas | Admin, Responsable SST, colaborador | Hay tareas por hacer | "N vencidas" (error) |
| Notificaciones | Roles de empresa | Hay notificaciones sin leer | — |
| Plan de trabajo | Admin y Responsable SST | Tareas vencidas, sin responsable o propuestas por confirmar | "N vencidas" (error) |
| Matriz de riesgos | Admin y Responsable SST | Riesgos altos o críticos sin control (RN-19) o sin evaluar | "Sin control" (advertencia) |
| Eventos | Admin y Responsable SST | Eventos abiertos o en investigación | "N graves" (error), si hay |
| Documentos | Admin y Responsable SST | Documentos en borrador | — |

- **Solo lo que pide una acción:** una fila aparece solo si hay algo por atender. "Vencida" es la misma regla que en Mis
  tareas y el plan.
- **El aviso de perfil incompleto** (admin) sigue arriba de todo, como aviso de advertencia.
- **Estados:** cada fuente se carga por separado. Mientras falta alguna, skeleton con la forma de las filas (después de
  ~300 ms). Si una falla, en su lugar va una fila de error ("No se pudo cargar la matriz de riesgos", ícono
  `circle-alert` en `--color-error-icon` y botón secundario "Reintentar"), y las demás se muestran igual.
- **"Estás al día":** solo cuando todo cargó y no hay nada: ícono `circle-check` 32 px en `--color-text-tertiary`,
  Título 3 y "Cuando haya algo por atender, aparecerá aquí." Un error nunca se muestra como "al día".
- **Staff:** "Cómo se está usando Norvia." con dos indicadores (empresas registradas, con las suspendidas en la
  aclaración, y personas con acceso vigente) y, si hay empresas suspendidas, una fila que lleva a Empresas.

### Panel de avance

Cómo va la gestión de seguridad y salud de la empresa (HU-087 y HU-089; decidido el 28-11-2026). Lo ven el
Administrador de empresa y el Responsable SST, en `/panel`. No repite el inicio: el inicio dice qué hay por atender, y el
panel cómo va la empresa. Por eso el inicio no enlaza al panel.

| Parte | Decisión |
|---|---|
| Pantalla | Nivel 1 (sin "Volver") y ancho general (`--layout-max-width`). Título 1 "Panel de avance" y "Cómo va la seguridad y salud en {empresa}. Cifras al {fecha y hora de Honduras}." en Cuerpo `--color-text-secondary`. No tiene acción principal |
| Grilla | Cinco cards con `--space-6` entre ellas, en 12 columnas: Riesgos (6) y Plan de trabajo (6), Vence este mes (12), y Eventos (8) y Documentos (4). Desde 768 px; por debajo se apilan en ese orden |
| Card | La card de siempre (`--color-bg-surface`, borde `--color-border-default`, `--radius-lg`, padding `--space-6`) con `--space-4` entre sus partes. Arriba, el Título 3 y, a la derecha, el link "Ver …" (Label con `chevron-right` 16 px). Debajo, la cifra principal en Display (30/36, `tabular-nums`) con su aclaración en Cuerpo secundario en la misma línea, y luego el desglose |
| Sin fila de indicadores | Cada card abre con su cifra. No hay indicadores sueltos arriba, porque repetirían los números de las cards |
| Riesgos | Cifra: los riesgos confirmados. Desglose: ListaMedidores de crítico a bajo. El nombre lleva el cuadrado de 10 px de `--color-riesgo-{nivel}` y el rango en Caption ("Alto 10–14"), como la leyenda del mapa de calor. La barra es `--color-dato-serie`, y el % se calcula sobre los evaluados. Al pie, en Cuerpo secundario: badge "Sin control" (advertencia) con "N alto o crítico", "N sin evaluar" y "N con evaluación residual". Link "Ver la matriz" |
| Plan de trabajo | Cifra: el % completado, con "N de T tareas completadas". Debajo, la barra de avance (la misma pista de 8 px) y cuatro cifras en Título 2 con su rótulo en Caption: Pendientes, En progreso, Completadas y Vencidas, esta última con el badge "Vencida" (error). En Caption: "Las canceladas no cuentan." Sin tareas, la cifra es "—" con "Todavía no hay tareas en el plan", nunca 0 %. Link "Ver el plan" |
| Vence este mes | Título "Vence en {mes}" (con el año si no es el actual) y, a la derecha, botones de solo ícono "Mes anterior" y "Mes siguiente" (`chevron-left` y `chevron-right`) con el mes en el medio (`aria-live="polite"`). Fuera del mes actual se suma el link "Este mes". Primero los recordatorios del reglamento y después las tareas |
| Recordatorios | Avisos con título en negrita. **Reunión de la comisión** (info, art. 24): solo si la empresa está obligada a tener comisión (HU-028). **Informe anual** (advertencia, art. 25.o): solo en noviembre. Los dos aclaran que Norvia no registra las reuniones ni genera el informe |
| Tareas del mes | Tabla de filas de 44 px con encabezado en Caption sobre `--color-bg-subtle`: Fecha, Tarea, Responsable y Estado (badges de la tarea, más "Vencida" si corresponde). Toda la fila lleva a la tarea en el plan. En celular, filas apiladas: la fecha en Caption, el título en Label, el responsable en secundario y los badges. Sin tareas, una línea con `circle-check` 16 px: "Ninguna tarea vence en {mes}." |
| Eventos | Título "Eventos de {año}". Cifra: los eventos del año sin los descartados. Desglose: ListaMedidores por tipo, en el orden fijo de § Estadísticas de eventos. Al pie: badge "Abierto" (advertencia) y "En investigación" (info), cada uno con su cifra. Link "Ver estadísticas" |
| Documentos | Cifra: las políticas y los procedimientos vigentes, y "N en borrador" en Cuerpo secundario. Botón secundario "Imprimir las vigentes" (`printer` 16 px), que abre la impresión de HU-076. Link "Ver documentos" |
| Links | Llevan a la pantalla tal cual, sin filtros: la matriz y el plan no leen filtros de la URL |
| Celular | Las cards apiladas; el mes baja debajo del título de su card; las cifras del plan pasan a 2 × 2; en ListaMedidores, la barra baja debajo del nombre |

- **Dos fuentes:** las cifras (Riesgos, Plan, Eventos y Documentos) y lo que vence en el mes cargan por separado. Cada
  fuente tiene su skeleton con la forma de sus cards, después de ~300 ms.
- **Error de las cifras:** un solo bloque de error en el lugar de las cuatro cards ("No se pudieron cargar las cifras del
  panel", con "Reintentar"). Vence este mes se sigue viendo, y al revés.
- **Error de Vence este mes:** dentro de su card, debajo del título y del mes (que siguen funcionando), "No se pudo
  cargar lo que vence en {mes}", con "Reintentar". Al cambiar de mes, el cuerpo muestra su skeleton y el mes nuevo se
  anuncia. Una tarea sin responsable dice "Sin responsable" en `--color-text-tertiary`, y la fecha va sin año ("30
  nov"), porque el año ya está en el mes de la card.
- **Card sin datos:** se reduce a su cifra en 0 y una línea con `circle-check` ("No se reportaron eventos en {año}.").
- **Empresa sin ningún dato:** un solo estado vacío (§ Estados de pantalla): ícono `gauge` 32 px, "Todavía no hay datos
  para el panel", "Cuando identifiques riesgos, armes el plan o se reporten eventos, aquí verás cómo va la empresa." y
  el botón principal "Ir a la matriz de riesgos". Debajo, Vence este mes solo si hay recordatorios.
- **Color:** el de riesgo solo en el cuadrado; las barras, de datos; los estados, con sus badges y avisos de siempre. El
  violeta solo en los links, el ítem del menú y el botón del estado vacío.
- **Accesibilidad:** cada card es una región (`section` con `aria-labelledby` a su título); cada medidor se enfoca y se
  anuncia con su cifra ("Alto: 2 riesgos, 18 %"), y la barra del plan con "Avance del plan: 50 %".

### Composición de la comisión (perfil, HU-028)

Cuántos representantes exige la Comisión Mixta según el número de trabajadores permanentes (arts. 12 y 14; decidido el
28-11-2026). Norvia no registra la comisión: solo hace el cálculo y recuerda el aviso del art. 17.

| Parte | Decisión |
|---|---|
| Dónde va | Dentro de la card "Actividad" del perfil, justo debajo del campo "Trabajadores permanentes", que es el dato del que sale. En la vista de solo lectura (Responsable SST), debajo de ese mismo dato |
| Forma | Bloque anidado de solo lectura: `--color-bg-subtle`, `--radius-md` (menor que el de la card), padding `--space-4` y `--space-3` entre sus partes. Arriba, `users` 16 px en `--color-text-secondary` y "Comisión Mixta de Higiene y Seguridad" en Label. No es un aviso (no comunica un estado) ni una card propia (es parte de la Actividad) |
| Obligada (10 o más) | "Tu empresa debe tener comisión, con el mismo número de representantes por cada parte." Debajo, dos cifras lado a lado (`<dl>`), cada una en `--color-bg-surface` con borde `--color-border-default`, `--radius-sm` y padding `--space-3`: "Por el empleador" y "Por los trabajadores" en Caption secundario, y "N representantes" en Título 2 (`tabular-nums`) seguido de "y N suplentes". Al pie, en Caption secundario: "Con {tramo} trabajadores permanentes, según el art. 14 del reglamento. Norvia no registra la comisión ni a sus integrantes." Por debajo de 480 px, las cifras se apilan |
| No obligada (0 a 9) | Solo la frase "Con menos de 10 trabajadores permanentes, tu empresa no está obligada a tener comisión (art. 12 del reglamento)." |
| Sin el dato | Admin: "Completa el número de trabajadores permanentes para saber si tu empresa debe tener comisión." Responsable SST: "Falta el número de trabajadores permanentes. Pide a quien administra la empresa que lo complete." No repite el aviso de perfil incompleto |
| Mientras se escribe | El bloque se actualiza en vivo con el número escrito, si es válido (`aria-live="polite"`), y suma en Caption secundario, con `clock` 16 px: "Se guarda al guardar los cambios del perfil." Si el número no es válido, muestra lo guardado y el error queda en el campo. El cálculo de la web es un espejo de la tabla del servidor |
| Al guardar otro número | Debajo del aviso de éxito, un aviso info aparte con el título "Comunica el cambio a la Secretaría de Trabajo." y el texto "El reglamento pide avisar los cambios en el número de trabajadores (art. 17)." Si cambia el tramo, suma una frase: "La comisión pasa de 1 a 2 representantes por parte.", "Ahora la empresa debe tener comisión, con 1 representante por parte." o "La empresa ya no está obligada a tener comisión." Se quita al volver a editar, igual que el de éxito |
| Primer registro | Guardar el número por primera vez (antes estaba sin registrar) no muestra el recordatorio: no es un cambio para la Secretaría |

### Landing

La página pública de `/`: explica qué hace Norvia, cómo funciona, qué cubre del reglamento y qué ve cada persona, para
que una empresa decida registrarse. Textos aprobados en la versión 3. Composición de la **versión 5 (30-11-2026)**:
portada al estilo de Slack, secciones más altas, sin íconos genéricos ni checks y con animaciones. Es la única pantalla
pública que no usa la barra del layout público.

**Excepciones de la landing** (material comercial; no se usan en la app):

- **La marca puede ser superficie,** no solo acción: marco de la ventana de la app, franja del reglamento y card abierta
  de "Cómo funciona". Variables propias, que no se personalizan por empresa:

| Variable | Claro | Oscuro | Uso |
|---|---|---|---|
| `--color-landing-marco` | `var(--color-brand-900)` | `var(--color-brand-950)` | Marco de la ventana, franja del reglamento, card abierta |
| `--color-landing-acento` | `var(--color-brand-300)` | igual | Números, etiquetas y textos de apoyo sobre el marco |
| `--color-landing-halo` | `var(--color-brand-50)` | `var(--color-brand-950)` | Halo detrás de la ventana y fondo de las capturas |
| `--color-landing-trazo` | `var(--color-brand-500)` | `var(--color-brand-400)` | Subrayado a mano del título |
| `--ease-landing` | `cubic-bezier(0.2, 0.8, 0.2, 1)` | | Animaciones de entrada de la landing |
| `--ease-landing-suave` | `cubic-bezier(0.22, 1, 0.36, 1)` | | Apertura de las cards de "Cómo funciona": arranca rápido y frena despacio hasta el ancho final |

- **Animaciones:** entrada escalonada de la portada (fundido y 24 px hacia arriba, 800 ms), subrayado que se dibuja,
  filas de lo pendiente que llegan una por una, ventana que llega inclinada y se endereza al desplazar (solo en
  navegadores con `animation-timeline`), y cada bloque que aparece al entrar en pantalla (700 ms, escalonado de a
  90 ms). Con reducción de movimiento, todo se ve quieto desde el principio.
- **Secciones más altas:** `--space-16` arriba y abajo en celular y `--space-16` × 2 desde 1024 px.

| Parte | Decisión |
|---|---|
| Barra | La misma altura y fondo que la barra pública: "Norvia" (Título 2, lleva a `/`), enlaces a las secciones en Label `--color-text-secondary` (desde 1024 px; bajan deslizándose, como "Ver cómo funciona"), y a la derecha "Iniciar sesión" (secundario) y "Registrar mi empresa" (principal, desde 640 px). Con sesión, solo "Ir a mi inicio" (secundario) |
| Portada | Como la de Slack: todo centrado sobre `--color-bg-surface`. Título en Portada con "demuestra que cumples" subrayado a mano, una línea en Cuerpo grande secundario, "Registrar mi empresa" (principal) y "Ver cómo funciona" (secundario, sin ícono; baja deslizándose hasta la sección, o salta directo con reducción de movimiento). Debajo, "Pensado para cumplir" (20/28 Medium secundario; 16/24 en celular) y los sellos; al final, la ventana de la app, que sigue más allá del pliegue |
| Sellos | En lugar de íconos, dos sellos tipográficos en `--color-text-secondary` (como una fila de logos), separados por `--space-12`: "Acuerdo / STSS‑053‑04" apilado y "ISO" en caja + "45001", con el número en Título 1. Desde el 30-11-2026 no van los de anonimato ni datos separados |
| Ventana de la app | Marco `--color-landing-marco` con tres puntos y la pestaña "Inicio · Norvia"; dentro, el menú y el inicio con lo pendiente (§ Inicio). Ancho `--layout-max-width-narrow` × 1,5; halo `--color-landing-halo` detrás de su mitad inferior |
| Cómo funciona | Cinco cards en dos filas (3 + 2, la segunda centrada), siempre una abierta. Cada card: número grande (40 px, `--color-text-tertiary`), etiqueta en mayúsculas espaciadas, título y "Ver el paso" al pie. En escritorio cada fila tiene un alto fijo (`--space-16` × 6): la abierta solo crece a lo ancho, nunca hacia abajo (1000 ms con `--ease-landing-suave`), se pinta con `--color-landing-marco` y muestra la frase y un detalle, que aparecen cuando la card casi terminó de crecer. El título tiene el mismo tamaño abierta o cerrada. Sin frase del ciclo debajo. Las cerradas van levemente giradas (−0,6° y 0,5°) y se levantan un poco al pasar el cursor, justo antes de abrirse. Trama de puntos y ondas en la esquina. En celular, apiladas; la abierta se despliega hacia abajo. **Con mouse se abren al pasar el cursor** (tras 120 ms, para que cruzar la sección no las abra todas) y queda abierta la última; en pantallas táctiles, al tocarlas, y con teclado, al enfocarlas. Botones con `aria-expanded` |
| Qué cubre | Franja `--color-landing-marco` a todo el ancho: título y "Norvia te ayuda a cumplir lo que exige el acuerdo STSS‑053‑04." a la izquierda; a la derecha, el código en grande (56 px) con "Acuerdo" y "Reglamento General de Medidas Preventivas". Debajo, los tres requisitos numerados (01–03) con una línea que se dibuja. Sin íconos y sin la nota de ISO 45001 |
| Cada quien ve lo que le corresponde | Tres cards: arriba, una captura real de la app sobre `--color-landing-halo` (matriz de riesgos, personas y una encuesta en el teléfono), entera a lo ancho y sin recortar a los lados, que se acerca al pasar el cursor; debajo, una píldora con la pantalla, el rol en Título 1 y lo que hace en una lista separada por líneas, sin checks |
| Privacidad | Texto a la izquierda y las tres garantías en Título 2, separadas por líneas que se dibujan; sin íconos |
| Preguntas frecuentes | **Alineadas a la izquierda** (pedido del 30-11-2026): el título y una línea en la columna izquierda (fija al desplazar en escritorio) y las preguntas en las dos columnas de la derecha, separadas por líneas, sin cards |
| Franjas | Portada `--color-bg-surface`, Cómo funciona `--color-bg-canvas`, Qué cubre la marca, Para cada persona y Preguntas `--color-bg-surface`, Privacidad y el cierre `--color-bg-canvas`. Contenido en `--layout-max-width` |
| Cierre | Sin recuadro (desde el 30-11-2026), centrado sobre `--color-bg-canvas`: Título de landing, una línea, "Registrar mi empresa" (principal) e "Iniciar sesión" (secundario) |
| Pie | Fondo `--color-bg-surface` con columnas: la marca y una línea, "Producto" (enlaces a las secciones, que bajan deslizándose como los de la barra) y "Cuenta" (iniciar sesión y registrar); debajo, "© 2026 Norvia" |
| Con sesión iniciada | La portada cambia los botones por el aviso info "Ya entraste a {empresa} como {rol}", el botón principal "Ir a mi inicio" y la nota para entrar a otra empresa. La barra, el cierre y el pie también dicen "Ir a mi inicio" |

- **Sale la sección del problema** ("La seguridad de tu empresa no cabe en un archivador") y la franja de respaldo
  con íconos: el acuerdo y la ISO pasan a los sellos de la portada, y el anonimato y los datos separados ya están en la sección de privacidad.
- **Solo promete lo que está en alcance:** sin precios (no hay planes de pago), sin testimonios ni cifras de clientes,
  y solo con lo que el reglamento pide y Norvia cubre.
- **Un solo botón principal por sección:** la barra, la portada y el cierre son secciones distintas.
- **Las capturas son de la app real** con los datos de prueba; si una pantalla cambia mucho, se vuelven a tomar.

### Mis tareas

Las tareas a cargo de la persona (HU-044). Ajustes del 28-11-2026 (rediseño de navegación, lote 3).

- **Por hacer:** primero las vencidas y después por fecha límite, la más próxima arriba; las tareas sin fecha van al final.
- **Terminadas:** plegadas al entrar, con un botón "Terminadas (N)" (`chevron-right`/`chevron-down` 16 px, `aria-expanded`).
- **Acciones por estado:** "Empezar" (pendiente); "Marcar como completada" y "Marcar como pendiente" (en progreso); "Reabrir"
  (completada). Las acciones de estado son botones secundarios; "Volver" queda solo para navegar (§ Volver).
- **Tarea con evidencia:** sección "Evidencias" en la tarjeta (adjuntar, ver y quitar según lo que mande el backend).
  Aviso info "Esta tarea pide una foto o un PDF como evidencia." El botón "Marcar como completada" aparece cuando ya hay
  al menos un archivo activo; si se intenta sin evidencia, el backend responde `plan.falta_evidencia`.
- **Tarea resaltada** (`/mis-tareas?tarea={id}`, desde la notificación "Ver la tarea"): fondo `--color-bg-selected`, borde
  `--color-focus-ring` y `aria-current`. La pantalla se desplaza hasta ella y le pasa el foco; si está entre las
  terminadas, ese grupo se abre.
- **Notificaciones:** entre el link ("Ver la tarea", "Ver la política") y "Marcar como leída" hay `--space-4`.

### Adjuntos

Archivos de tareas, eventos, documentos y vínculos. Los formatos, el tamaño y si se puede adjuntar o quitar los decide
el backend (`puedeSubir`, `tiposPermitidos`, `puedeDesactivar`); el front no fija números ni MIME. Íconos Lucide 16 px,
trazo 1.5, siempre con texto (salvo el de formato en la fila, que va junto al nombre).

| Parte | Decisión |
|---|---|
| Zona | Una sola **fila baja** (`--space-2` de padding, borde punteado `--color-border-default`, `--radius-md`). A la izquierda: **Adjuntar archivo** (`paperclip`) y, si el tipo admite imagen, **Tomar foto** (`camera`); ambos botones secundarios. A la derecha de la fila, `upload` 16 px en `--color-text-tertiary` (arrastre). No hay caja alta de soltar |
| Formatos | **Debajo, alineados a la derecha:** Caption `--color-text-secondary` “Formatos aceptados”, chips neutros (misma receta que el badge neutro: `--color-bg-subtle`, borde `--color-border-default`, `--radius-sm`, Caption) con la etiqueta corta (PDF, JPG, PNG) y, al lado, `tabular-nums` “hasta N MB”. N y los chips salen del catálogo |
| Tomar foto | Abre el **modal de formulario** (§ Modal): pide la cámara (`getUserMedia`, trasera por defecto), vista previa con botón **Cambiar cámara** (`SwitchCamera`) para pasar a la frontal, y pie “Cancelar” + “Capturar”. No abre el selector de archivos ni la galería. Si el navegador niega el permiso, aviso de error en el modal |
| Fila de archivo | Ícono 16 px (`file-text` pdf/docx/xlsx, `image` fotos) en `--color-text-secondary`, nombre, tamaño y fecha en Caption `tabular-nums`. **Ver** (`eye`) siempre, como link: pide una URL prefirmada corta y la abre en una pestaña. Fotos y PDF se muestran en el navegador (`inline`); Word/Excel se descargan. **Quitar** (`trash-2`) solo si `puedeDesactivar`, en `--color-action-danger` |
| Quitar | Diálogo de peligro: "¿Quitar «{nombre}»?" · "Dejará de verse en la lista; el registro queda en el historial." En el reporte, antes de enviar: "No se enviará con el reporte." |
| Vacío | Ícono `paperclip` 32 px y "Todavía no hay archivos." |
| Error | Aviso error con el motivo (formato o tamaño), sin subir |
| Envío | Barra "Enviando… N %" (`--color-action-primary` sobre `--color-bg-subtle`) y el botón deshabilitado. Si falla, aviso y se puede reintentar sin perder lo llenado |
| Imagen | Antes de validar: lado máximo 1600 px, calidad 80 %; si no reduce, se envía el original. PDF, docx y xlsx no se tocan |
| Reporte de evento | Al menos una evidencia (foto o PDF). Vista previa local; se envían en el mismo POST. Después, quien reportó no las ve |
| Vínculo | Avatar circular de `--space-16` (64 px): foto o iniciales. “Cambiar foto” reutiliza la zona de adjuntar. Documento de identidad en bloque aparte. Máximo 1: subir otro reemplaza (solo se muestra el activo) |

### Navegación de sección

Para moverse entre las partes de un área con varias pantallas hermanas, como los catálogos del staff (HU-023).

| Parte | Decisión |
|---|---|
| Forma | Enlaces en una fila, sobre una línea `--color-border-default`, debajo del título del área. No son botones ni pestañas de contenido: cada uno es una página con su URL |
| Texto | Label (14px Medium) en `--color-text-secondary`; al pasar el cursor, `--color-text-primary` |
| Actual | `aria-current="page"`, texto `--color-text-selected` y barra inferior de 2px del mismo color. El color de marca no comunica estados (badges), pero sí indica dónde se está, como en la lista del select |
| Alto | 44px (`--control-height-touch`), también en escritorio, para que el área de toque sea cómoda |
| Celular | La fila se desplaza en horizontal si no cabe, sin ensanchar la página ni partir las palabras |

- **Solo en las listas del área** (28-11-2026): el encabezado del área ("Catálogos") y la navegación de sección van en
  las pantallas hermanas. Los detalles y formularios (un peligro, una pregunta, una plantilla) son nivel 2: llevan su
  propio título (el elemento o la acción), "Volver" a su lista y el ancho `--layout-max-width-narrow`. El menú sigue
  marcando el área.
- **Acción de crear:** cada sección es su propia pantalla, así que su acción de crear ("Nueva categoría", "Nuevo
  peligro"…) es el botón principal, solo para quien puede editar.
- **Solo consulta:** el aviso info para soporte de plataforma va en las listas y también en cada detalle.

### Campo de fecha

Usos: fecha y hora del accidente; fecha límite de una tarea (sin hora).

| Parte | Decisión |
|---|---|
| Caja | Igual que el input, con ícono `calendar` 16px a la derecha |
| Formato | dd/mm/aaaa; sin valor, "dd/mm/aaaa" en `--color-text-tertiary` |
| Entrada | Se escribe (las barras se agregan solas) o se elige en el calendario |
| Calendario | Como la lista del select: `--color-bg-elevated`, `--radius-xl`, `--shadow-2`. La semana empieza el domingo |
| Hoy | Borde `--color-border-strong` |
| Día elegido | Fondo `--color-action-primary`, texto `--color-text-on-brand` |
| Días no permitidos | Estilo deshabilitado; no se eligen |
| Celular | El calendario se abre como hoja inferior |

- **Posición:** el calendario se abre a 4px debajo del campo; si no cabe, encima. Queda fijo respecto a la pantalla,
  así no lo recorta un contenedor con desplazamiento, como el cuerpo de un modal.
- **Teclado:** flechas (día y semana), Inicio/Fin (semana), RePág/AvPág (mes), Enter elige y Esc cierra solo el
  calendario y devuelve el foco a su botón. "Hoy" es la fecha de Honduras, sin importar la zona del navegador.
- **Restricciones:** el accidente no admite fechas futuras. La fecha límite no admite fechas pasadas
  al crear la tarea; al editar se conserva la que tenía, aunque esté vencida.
- **Hora del accidente:** campo aparte, junto a la fecha, en 12 horas con a. m. / p. m.; se escribe,
  sin selector de reloj. Acepta "2:30 pm", "230p" o "14:30" y al salir del campo lo deja como "02:30 p. m.", con el
  ícono `clock` a la derecha. Si la fecha es hoy, la hora no puede ser futura; al cambiar la fecha se vuelve a revisar.

### Estados de pantalla

**Vacía:** dos casos distintos, centrados y con `--space-16` arriba y abajo.

| | Vacía al inicio (sin datos) | Sin resultados (búsqueda o filtro) |
|---|---|---|
| Ícono | 32px en `--color-text-tertiary`, del módulo | `search` 32px |
| Título | Título 3 ("Todavía no hay riesgos identificados") | "No hay resultados para «ruido»" |
| Texto | Cuerpo secundario: qué es y para qué sirve | "Prueba con otra palabra o quita los filtros." |
| Acción | Botón principal ("Identificar riesgo") solo si el rol puede | Link "Quitar filtros"; sin botón principal |

Si el rol no puede crear, solo el mensaje ("No tienes encuestas pendientes").

- **Vacía al inicio sin filtros** (28-11-2026): si la lista no tiene ningún dato, no se muestran los filtros ni el
  buscador; vuelven cuando hay datos o un filtro aplicado (por ejemplo, Eventos y Plan de trabajo).
- **Un solo estado vacío por pantalla:** si una pantalla tiene varias secciones sin datos (Plan de trabajo: propuestas y
  tareas), se muestra un solo estado vacío que explica de dónde salen los datos y ofrece la acción.
- **Sección sin novedades:** cuando una pantalla tiene datos pero una sección auxiliar no tiene nada (el plan sin tareas
  nuevas para proponer), la sección se reduce a una línea en Cuerpo `--color-text-secondary` con `circle-check` 16 px,
  para no empujar el contenido hacia abajo.

**Cargando:** skeleton (bloques `--color-bg-subtle`, `--radius-sm`, con la forma del contenido).
Aparece solo si la carga pasa de ~300ms; pulso suave que se apaga con reducción de movimiento.
El spinner queda solo dentro de botones.

**Error al cargar:** en el lugar del contenido, no en un toast. Ícono de error, título ("No se pudo
cargar la lista de riesgos"), texto ("Revisa tu conexión e inténtalo de nuevo.") y botón
secundario "Reintentar".

**Sin acceso o no existe:** el mismo mensaje en ambos casos ("No encontramos lo que buscas" + link
al inicio), para no confirmar que un recurso existe en otra empresa.

- **Con sesión:** se muestra dentro del layout de sesión, con el menú a la vista y ningún ítem marcado. El link es
  "Ir al inicio" (`/inicio`), no la landing pública. El título de la pestaña queda en "Norvia", sin el nombre de la
  pantalla pedida.
- **Sin sesión:** en el layout público, con "Volver" y "Ir a la página principal".

### Pregunta de encuesta

Bloque que se repite por pregunta; dentro va el control según el tipo
(`respuesta_breve` → área de texto, `seleccion_unica` → radios, `seleccion_multiple` → checkboxes).

| Parte | Decisión |
|---|---|
| Enunciado | Numerado ("1.", "2."…), Título 3 (16/24), `--color-text-primary` |
| Obligatoria | Asterisco `*` en `--color-error-text` tras el enunciado; al inicio de la encuesta, "Las preguntas con * son obligatorias" |
| Ayuda (opcional) | Cuerpo en `--color-text-secondary`, debajo del enunciado |
| Enunciado → opciones | `--space-3` |
| Entre preguntas | `--space-8` |
| Contenedor | Una sola card para toda la encuesta; sin cards por pregunta |
| Error | Mensaje de grupo debajo de las opciones ("Esta pregunta es obligatoria.") |

### Resultados de encuesta

Los resultados anónimos de una encuesta: indicadores arriba y, debajo, una sola card con el resultado de cada pregunta.

| Parte | Decisión |
|---|---|
| Indicadores | Tres: participantes, respuestas de la versión vigente y periodo analizado (primera y última respuesta). Valor en Display (30/36), etiqueta y aclaración en Caption `--color-text-secondary` |
| Pregunta de selección | Lista de medidores, una fila por opción: nombre, barra y cifra "cantidad · %" |
| Barra | 8px de alto, extremos redondeados, `--color-dato-serie` sobre la pista `--color-dato-pista`. Todas las barras de una pregunta miden lo mismo (la columna de la cifra tiene ancho fijo) |
| Orden | El de la encuesta, no por cantidad: las opciones suelen tener un orden propio (por ejemplo, de menos a más horas) |
| Selección múltiple | Se aclara que se podía elegir más de una opción y que los porcentajes pueden sumar más de 100 % |
| Respuestas breves | En bloques `--color-bg-subtle` con `--radius-md`, sin autor y en **orden alfabético**, no en el orden en que se guardaron (ese orden podría identificar a quien respondió). Con más de 8 se muestran las primeras y "Ver las N respuestas" |
| Menos de 3 respuestas | Solo los indicadores y un aviso info que explica que el detalle se oculta para proteger el anonimato y cuántas respuestas van |
| Teclado | Cada fila es enfocable y se anuncia con su cifra ("Siempre: 6 respuestas, 50 %"); el hover y el foco la resaltan con `--color-bg-subtle` |
| Celular | La barra baja debajo del nombre y la cifra, a todo el ancho |
| Peligros sugeridos | Card propia entre los indicadores y el detalle. Por peligro: nombre, badge de estado, "Lo indican N de T respuestas · %" con la misma barra, y las preguntas que lo originaron con su cifra. Orden por respaldo. Con menos de 3 respuestas, una línea en `--color-text-secondary` (no un segundo aviso). Si falla su carga, el resto de los resultados se sigue viendo |
| Versión histórica (HU-034) | Si la encuesta tiene versiones anteriores reemplazadas, barra superior sobre los indicadores con selector de versión (`?version=`) y enlace "Comparar versiones" |

No se usan tortas ni donas: las barras sobre una misma base se comparan mejor.

### Encuestas anteriores y comparación (HU-034)

- **Historial (`/encuestas/historial`):** al ancho general (`--layout-max-width`), `<Volver a="/encuestas">`, buscador con espera de 300 ms por título o categoría, botón principal "Comparar resultados", estados vacío inicial / sin resultados / error con "Reintentar", y tabla con título (enlazado a resultados), badges de estado y versiones, categorías, fecha (`Cerrada` o `Última versión publicada`), respuestas/participantes en `tabular-nums` y accesos directos ("Resultados y peligros", "Comparar"). En celular resume fecha, categorías y acciones debajo del título.
- **Comparación (`/encuestas/comparar`):** selectores de periodo Base (A) y Comparar con (B) sincronizados con `?base=` y `?comparar=` (con botón "Intercambiar"), tarjetas resumen A vs B, aviso `RN-73` cuando cualquiera tenga menos de 3 respuestas, comparativa de peligros sugeridos por versión y barras comparativas emparejadas por opción (`--color-text-tertiary` para Base A y `--color-dato-serie` para Comparada B, sobre pista `--color-dato-pista`), con variación en puntos porcentuales (`Δ pp`), aviso para respuestas breves y bloque aparte para preguntas sin par.

### Estadísticas de eventos

Cuántos eventos hubo en un periodo. Usa las mismas piezas que los resultados de encuesta: indicadores arriba y listas de medidores en una sola card.

| Parte | Decisión |
|---|---|
| Periodo | Dos campos de fecha (Desde, Hasta) que se aplican al cambiar, sin botón, y atajos de texto: "Últimos 12 meses" (por defecto), "Este año" y "El año pasado". Mientras el periodo no es válido, se ven las cifras anteriores y el error junto al campo |
| Indicadores | Eventos (con el periodo), Graves (con su %) y Tipo más frecuente |
| Desglose | Por tipo (los cuatro, en orden fijo), por gravedad y por mes (todos los meses, también con 0). Cada fila: nombre, barra y "cantidad · %" sobre el total del periodo; si hubo graves, "N graves" debajo del nombre |
| Sin eventos | Los indicadores en 0 y un estado vacío en lugar de las listas |
| Privacidad | Solo cifras: ni descripciones, ni lugares, ni quién reportó |

### Documento

Contenido de una política o un procedimiento (HU-070). Se guarda en Markdown y se muestra sin interpretar HTML (16-arquitectura §9).

| Parte | Decisión |
|---|---|
| Contenedor | Una card (`--color-bg-surface`, borde `--color-border-default`, `--radius-lg`), al ancho de documentos (`--layout-max-width-narrow`) |
| Texto | Cuerpo grande (16/24), `--color-text-primary`; entre bloques, `--space-4` |
| Títulos | Un nivel debajo del título de la página: `#` → Título 2 (20/28), `##` → Título 3 (16/24 Semibold), `###` → 16/24 Medium. Entre secciones, `--space-8` |
| Listas | Con viñeta o numeradas, sangría `--space-6`, `--space-2` entre ítems. La numeración sigue donde quedó (un procedimiento que sigue en 3. empieza en 3.) |
| Negrita | Semibold (600); no se usa bold (700) |
| `[Completar: …]` | Resaltado como advertencia: fondo `--color-warning-bg`, borde `--color-warning-border`, texto `--color-warning-text`, `--radius-sm`, padding `--space-1` a los lados. El texto se ve completo |

- **Encabezado de la página:** título del documento (Título 1), badges de tipo (neutro: no es un estado) y de estado, y una línea en Caption con la versión, quién la generó o aprobó y cuándo, y la plantilla de origen.
- **Avisos sobre un borrador:** info "Revisa el contenido antes de aprobarlo" (HU-070: la empresa debe revisarlo) y, si quedan `[Completar: …]`, advertencia "Faltan datos por completar" con la lista de lo que falta. La lista va en viñetas: los propios datos llevan comas y "y".
- **Generar:** plantillas como radios (título y tipo debajo), título opcional y botón principal "Generar borrador". Sin rubro en el perfil, un aviso de advertencia con el enlace al perfil en lugar del formulario.
- **Acciones del borrador:** junto al título, solo para el Responsable SST y solo si la versión es un borrador. Un solo botón principal: el siguiente paso.
  - **Con datos por completar:** solo "Editar borrador", principal. El aviso de advertencia agrega "Cuando no falte ninguno, podrás aprobarlo."
  - **Sin datos por completar:** "Editar borrador" secundario y "Aprobar" principal (ícono `circle-check`).
- **Documentos vigentes (HU-074):** pantalla "Políticas y procedimientos" para todas las personas de la empresa, en el menú de todos los roles de empresa.
  - **Lista:** campo "Buscar" (por nombre, espera a que se deje de escribir) y una card por documento con el título como enlace y debajo, en Caption, "Política · versión 2 · vigente desde el 25 nov 2026". Primero las políticas, cada grupo por título. Sin documentos vigentes, estado vacío sin buscador; sin resultados, "No hay documentos para «…»" con "Quitar la búsqueda".
  - **Documento:** el título con el botón secundario "Descargar PDF" (ícono `download`), los badges de tipo y "Vigente", y la línea con versión, fecha y quién lo aprobó. No muestra la plantilla ni avisos de borrador.
  - **Descargar PDF:** abre la impresión del navegador, que lo guarda como PDF o lo imprime. Se imprime solo el documento: sin la barra de la app, "Volver", botones, badges ni el borde de la card. El título de la página es el nombre que el navegador propone para el archivo.
  - **Desde la notificación** de una política nueva, el enlace "Ver la política" abre esta pantalla.
- **Imprimir las vigentes (HU-076):** en `/documentos` (admin y Responsable SST), junto a "Generar documento", el botón secundario "Imprimir las vigentes" (ícono `printer`) abre `/documentos/imprimir`, al ancho de documentos (`--layout-max-width-narrow`). El botón aparece siempre que haya documentos, porque la lista muestra el estado de la versión de trabajo y un documento con borrador puede tener además una vigente: si no hay ninguna, lo avisa la vista.
  - **Pantalla:** "Volver a documentos", una línea en Cuerpo secundario ("El diálogo de impresión permite imprimir o guardar como PDF. Cada documento empieza en una página nueva.") con el botón principal "Imprimir / Guardar PDF" (ícono `printer`, `window.print()`), y debajo la portada y cada documento, cada uno en su card como en § Documento.
  - **Portada:** Título 1 "Políticas y procedimientos vigentes", la fecha de generación en hora de Honduras en Caption, los datos de la empresa (razón social, RTN y dirección, o "No registrada") y la lista numerada de los documentos incluidos, cada uno con su título y, debajo en Caption, "Política · versión 2 · vigente desde el 25 nov 2026 · aprobada por Sara Seguridad". Primero las políticas y después los procedimientos, cada grupo por título.
  - **Cada documento:** el título en Título 1, la misma línea de versión, fecha y quién aprobó, y el contenido. Sin badges ni anexos.
  - **Impresión:** página vertical, como HU-074. Se imprimen solo la portada y los documentos, sin la barra de la app, "Volver" ni el botón, y sin el borde ni el relleno de las cards. Cada documento empieza en una página nueva (`break-before: page`). El nombre que el navegador propone para el archivo es "Políticas y procedimientos vigentes — {razón social}".
  - **Sin documentos vigentes:** estado vacío con el ícono `file-text`, "No hay documentos vigentes para imprimir", la explicación "Cuando se apruebe una política o un procedimiento, podrás imprimirlos todos juntos desde aquí." y el botón secundario "Ver documentos". No se ofrece imprimir.
- **Aprobar:** diálogo de confirmación "¿Aprobar «{título}»?" con la consecuencia: "Quedará vigente y ya no se podrá editar." (o "Reemplazará a la versión vigente…" si ya hay una) y, si es una política, "Norvia avisará en Norvia y por correo a las personas con acceso vigente a la empresa." Botón "Aprobar" principal, no de peligro: no quita nada. Al aprobar, aviso de éxito "«{título}» quedó vigente." y el documento se muestra ya vigente, sin acciones. Si alguien lo aprobó antes, aviso de error con lo que pasó y el documento como quedó.
- **Crear nueva versión (HU-073):** en `/documentos/{id}`, solo para el Responsable SST cuando la versión de trabajo está `vigente`. Botón principal "Crear nueva versión" (ícono `file-plus-2`) junto al título → diálogo de confirmación "¿Crear una versión nueva de «{título}»?" explicando que se creará la versión siguiente en borrador a partir de la vigente y que la vigente seguirá publicada hasta aprobar la nueva (botón principal "Crear versión", no de peligro). Al confirmar, navega directo al editor (`/documentos/{id}/editar`) con aviso de éxito; si alguien ya había abierto un borrador (`409`), muestra el error y recarga el documento. Cuando el borrador es versión 2 o superior, el aviso informativo aclara que parte de la versión vigente y que las personas de la empresa siguen viendo la vigente hasta aprobarlo.
- **Historial de versiones y consulta anterior (HU-073):** debajo del documento en `/documentos/{id}` (para Responsable SST y admin, cuando hay más de una versión), una card "Historial de versiones" con tabla (versión, estado, registro de creación/aprobación y enlace "Consultar"; la versión ya visible se marca como "En pantalla"). Cada versión anterior se abre en `/documentos/{id}/versiones/{versionId}` (`--layout-max-width-narrow`), con "Volver al documento", badges, aviso info de solo lectura y el contenido completo.

### Editor de documento

Pantalla para editar el borrador de un documento (HU-071), al ancho general (`--layout-max-width`).

| Parte | Decisión |
|---|---|
| Columnas | En escritorio (≥1024px), el editor a la izquierda y la vista previa a la derecha, cada uno en su card, con `--space-6` entre ellas. En celular y tablet, la vista previa va debajo del editor |
| Área de texto | La del design system, con una excepción: arranca en 384px (16 líneas) y **crece con todo el documento**, sin desplazamiento propio, para no tener dos barras de desplazamiento. Lleva contador ("2451 / 50000") y la ayuda del formato (`#`, `##`, `-`, `1.`, `**negrita**`, `[Completar: …]`) |
| Vista previa | Título 3 "Vista previa" y, a la derecha en Caption `--color-text-secondary`, cuántos datos quedan por completar ("2 datos por completar", "Nada por completar"); se anuncia al cambiar. Debajo, el documento como en § Documento, actualizado al escribir |
| Acciones | Abajo: "Cancelar" (link) y el botón principal "Guardar borrador". Al guardar, vuelve al documento con un aviso de éxito; "Volver" desde ahí lleva a la lista, no al editor |
| Cambios sin guardar | Salir dentro de Norvia abre el diálogo de confirmación "¿Salir sin guardar los cambios?" con "Cancelar" y "Salir sin guardar" (peligro). Al recargar o cerrar la pestaña avisa el navegador |
| Versión aprobada | Si el documento ya no tiene borrador, en lugar del editor va un aviso info "Este documento no tiene un borrador" con el enlace al documento |

### Etiqueta de riesgo

Muestra la clasificación de un riesgo en listas, tablas y detalle.

| Parte | Decisión |
|---|---|
| Forma | Chip neutro, como un badge: fondo `--color-bg-subtle`, borde `--color-border-default`, `--radius-sm`, Caption Medium |
| Color | Solo un cuadrado de 10px con `--color-riesgo-{nivel}` y `--radius-sm`, a la izquierda del texto |
| Texto | "Alto · 12": nivel y número, en `--color-text-primary` y con cifras tabulares. Nunca en el color del riesgo |
| Sin evaluar | "Sin evaluar", sin cuadrado y en `--color-text-secondary` |

- **No es un badge de color:** así "Bajo" no se confunde con "Activo" (éxito) ni "Crítico" con un error.
- **Inicial y residual (HU-040):** en el detalle del riesgo, dos paneles lado a lado ("Inicial · Antes de los controles" y "Residual · Con los controles aplicados"), cada uno con su etiqueta, la probabilidad y la severidad, y quién evaluó. Debajo, una frase dice si el riesgo bajó, siguió igual o subió. En celular los paneles se apilan. En la lista de la matriz, el residual va en su propia columna; en celular, bajo el nivel con el rótulo "Residual".
- **Los badges de estado siguen aparte:** un riesgo puede llevar los dos, por ejemplo "Alto · 12" y "Por revisar", o "Alto · 12" y "Sin control".

### Mapa de calor de riesgo

La matriz de probabilidad × severidad, de 5 × 5. Se usa en tres lugares:
- en la matriz (HU-038), para ver cuántos riesgos hay en cada celda;
- al evaluar (HU-037), para elegir la celda;
- en el PDF (HU-075).

| Parte | Decisión |
|---|---|
| Ejes | Severidad en horizontal (1 → 5) y probabilidad en vertical (5 arriba). Títulos "Severidad" y "Probabilidad" en Label, números en Caption `--color-text-secondary` |
| Celda | Mínimo 44px, fondo `--color-riesgo-{nivel}` según P × S, separación de 2px (el fondo de la card entre celdas), `--radius-sm` |
| Contenido | En la matriz, la cantidad de riesgos (en negrita; vacía si no hay); al evaluar, el número P × S. Siempre en `--color-riesgo-{nivel}-texto` |
| Leyenda | Debajo, los cuatro niveles con su cuadrado, nombre y rango ("Alto 10–14") |
| Elegir (HU-037) | El mapa es un atajo: cada celda es un botón que elige la probabilidad y la severidad a la vez. El control principal son las dos listas de radios con la explicación de cada valor (RN-80), que quedan sincronizadas con el mapa. La celda elegida (`aria-pressed`) y la que tiene foco llevan un anillo de 2px `--color-text-primary` por dentro y un halo de 2px del fondo, para que se vean sobre cualquier color. Se anuncia "Probabilidad 3, severidad 4: nivel 12, alto" |
| Ver (HU-038) | Una celda con riesgos es un botón que filtra la lista a esos riesgos; tocarla otra vez, o la X del filtro que aparece sobre la lista, lo quita. Se anuncia "Probabilidad 3, severidad 4: 2 riesgos, alto". Las celdas sin riesgos conservan su color, pero no son interactivas ni tienen número. Junto al mapa van el total, los sin evaluar (enlace que filtra la lista) y la leyenda |
| Celular | El título "Probabilidad" pasa arriba del mapa, en horizontal; así cabe en 390px sin reducir las celdas de 44px |
| Impresión | Se imprimen los colores (`print-color-adjust: exact`); el número y la leyenda permiten leerla en blanco y negro |

- **Impresión / PDF de la matriz (HU-075):** desde `/riesgos` el botón secundario "Imprimir o descargar PDF" abre `/riesgos/imprimir`, con encabezado oficial (datos de empresa y fecha de generación de Honduras), mapa de calor 5 × 5 en solo lectura con su leyenda, tabla completa de riesgos confirmados (peligro, actividad, evaluación inicial, residual y controles) y botón principal "Imprimir / Guardar PDF" (`window.print()`). En impresión usa página apaisada aislada (`@page matriz { size: landscape; margin: 12mm; }`), conserva colores de celdas, `.cuadro-riesgo` e insignias (`print-color-adjust: exact`) y oculta controles de navegación (`.no-imprimir`) sin afectar la orientación vertical de `HU-074`.

**Guía visual:** `documentacion-proyecto-final/design-system/index.html` muestra cada decisión con su ejemplo,
anotaciones superpuestas (activables) y todos los estados. Usa exactamente estas variables.
Sus estilos están en `design-system.css` y su comportamiento en `design-system.js`, en la misma carpeta.

---

## Personalización por empresa

**Alcance:** E2, como Should (HU-121; decisión D31 y reglas RN-97 y RN-98). La arquitectura (variables
semánticas) ya lo soporta. La guía HTML incluye una demostración interactiva.

### Qué personaliza cada empresa

| Personalizable | Nunca personalizable |
|---|---|
| **Un** color de marca (hex) | Neutros, fondos, texto |
| Logo (versión clara y oscura) | Avisos (info, éxito, advertencia, error) |
| | Colores de riesgo |
| | Tipografía, espaciado, radios, sombras |

Se pide un solo color: varios colores por empresa no garantizan legibilidad, obligan a
decidir roles distintos por empresa y compiten con avisos y riesgo.

### Cómo funciona

1. Las **variables semánticas no cambian**: `--color-action-primary` apunta a `--color-brand-600`,
   `--color-bg-selected` a `--color-brand-50`, etc. Única excepción: marcas claras con botón de
   texto oscuro (ver "Color exacto").
2. Lo único que se reemplaza por empresa es la **escala de marca** `--color-brand-50` … `--color-brand-950`.
3. El violeta del SaaS es el **tema por defecto**: lo ven las empresas que no personalizan, el login
   (antes de identificar la empresa), la web comercial y los emails.

### Cómo se genera la escala

Se trabaja en **OKLCH**: L (luminosidad percibida, 0–1), C (intensidad), H (tono en grados).
No se usa HSL porque su luminosidad no coincide con la percepción (un amarillo y un azul con la
misma L de HSL se ven muy distintos).

Para cada tono de la escala:

- **H: se toma del color de la empresa.** Es lo que lo hace "suyo".
- **L: la fija el sistema** con la tabla de abajo, medida sobre la escala violeta. Garantiza el mismo
  ritmo de claros y oscuros, y el mismo contraste, para todas las empresas.
- **C: la del color de la empresa × la curva de abajo.** Los extremos se desaturan.
- **Gamut:** si la combinación no se puede mostrar en pantalla, se baja C de a poco hasta que se pueda
  (L y H no se tocan).

| Tono | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| L (fija) | 0.968 | 0.938 | 0.877 | 0.786 | 0.674 | 0.561 | 0.458 | 0.397 | 0.341 | 0.289 | 0.221 |
| Curva de C | 0.07 | 0.13 | 0.27 | 0.46 | 0.70 | 0.92 | 1.00 | 0.85 | 0.69 | 0.55 | 0.39 |

**Color exacto.** Se evalúa en este orden:

1. **Contraste ≥ 4.5:1 con texto blanco:** el color va tal cual como `brand-600`. Los tonos vecinos se
   corren lo necesario para que la escala siga ordenada (700–950 más oscuros, 50–500 más claros).
2. **Si no, contraste ≥ 4.5:1 con texto oscuro (neutral-900)** (marcas claras: amarillo, celeste,
   pastel) **(P):** el botón principal usa el color exacto **con texto oscuro**. Para eso, a esa
   empresa se le sobrescriben `--color-action-primary` (color exacto), `-hover` y `-pressed`
   (el mismo color con L −0.05 y −0.10) y `--color-text-on-brand` (neutral-900). Todo lo que va sobre
   `--color-action-primary` (texto e íconos del botón, tilde del checkbox) usa `--color-text-on-brand`. La escala `brand-*`
   se genera normal, así links, ítem activo y foco usan tonos que se leen.
3. **Si no pasa ninguno** (tonos medios): se usa el 600 generado con texto blanco y se avisa
   "Ajustamos tu color para que sea legible".

**No se usan opacidades** para los tonos de marca: el resultado dependería del fondo, el contraste
sería impredecible, se mezclarían al superponerse (fila seleccionada + hover) y complicaría el
modo oscuro. La opacidad queda solo para el overlay de modales y las sombras.

### Validación antes de guardar

| Par | Mínimo |
|---|---|
| Texto blanco sobre `brand-600` (botón) | 4.5:1 |
| Texto blanco sobre `brand-700` (botón en hover) | 4.5:1 |
| `brand-700` sobre `brand-50` (ítem de menú activo) | 4.5:1 |
| `brand-500` sobre blanco (anillo de foco) | 3:1 |
| `brand-600` sobre blanco (link) | 4.5:1 |
| **Oscuro:** `brand-300` sobre neutral-900 (link) | 4.5:1 |
| **Oscuro:** `brand-200` sobre `brand-900` (ítem de menú activo) | 4.5:1 |
| **Oscuro:** `brand-400` sobre neutral-900 (anillo de foco) | 3:1 |

En los pares del botón, "texto blanco" pasa a ser `--color-text-on-brand` cuando la empresa usa
botón con texto oscuro. Además, si el botón se distingue poco del fondo oscuro (marcas muy
oscuras, como azul marino o grafito), se avisa con la vista previa en modo oscuro.

### Casos especiales

| Si la empresa elige… | Comportamiento |
|---|---|
| Un color muy claro (amarillo, pastel) | Botón con el color exacto y texto oscuro (P); el resto de la escala se genera normal |
| Un tono medio que no pasa con ningún texto | Se ajusta el 600 y se avisa con vista previa |
| Rojo, naranja, amarillo, verde o rosa intenso | Se permite, pero se advierte que se parece a avisos y riesgo, con vista previa junto a los badges |
| Negro, gris o casi sin color | La escala sale gris (estilo "grafito"); se acepta |
| Un color que ya pasa el contraste | Se usa exacto en el botón principal |

### Almacenamiento y aplicación

- **Solo se guarda el color que elige la empresa** (un HEX), además de sus logos. La escala, los colores
  del botón y el color de texto sobre la marca no se guardan: se deducen del color, y guardarlos
  repetiría un dato calculado (3FN, D31).
- **Al cargar la app** se lee el color, se genera la escala con el método de arriba y se aplica sobre
  `--color-brand-*` en `:root` (y, si la empresa usa botón con texto oscuro, sobre
  `--color-action-primary*` y `--color-text-on-brand`). El cálculo toma microsegundos y es el mismo de
  la vista previa, así que lo que se ve al configurar es lo que se ve después.
- **El servidor no calcula la escala:** solo valida el formato del color. Ningún color se rechaza por
  contraste (se ajusta o se advierte; ver "Color exacto" y "Casos especiales").
- En la pantalla de configuración, el mismo cálculo corre en vivo para la vista previa.
- Las conversiones se resuelven con librerías conocidas (por ejemplo Culori o Color.js).

### Pantalla de configuración: Color y logo (HU-121)

Decidida el 29-11-2026. Prototipo: <https://claude.ai/artifact/S4nwpjwHxteJQm2ouxuYT1> (privado: para que el equipo lo abra hay que compartirlo).

**Lugar y acceso**

- **Ruta y nivel:** `/empresa/apariencia`, título "Color y logo", nivel 2 con "Volver al perfil de la empresa". No lleva
  ítem en el menú (se usa poco); el menú sigue marcando "Perfil de la empresa".
- **Entrada:** card "Color y logo" al pie del perfil, después de "Identificación" y "Actividad", con una muestra del color
  (44 px, `--control-height-touch`, `--radius-md`), el código o "Color de Norvia", qué logos hay y el logo a 24 px. Botón secundario
  "Personalizar" (`palette` 16 px). Sin personalización: "Usas el tema de Norvia. Elige el color y el logo de tu empresa."
- **Solo el Administrador de empresa** ve la card y la pantalla (RN-97). Otro rol que entra por URL ve "No encontramos lo
  que buscas" (§ Estados de pantalla).

**Disposición:** una columna de `--layout-max-width-narrow`, como todo formulario, con `--space-6` entre bloques. El
orden sigue cómo lo piensa la persona y no cómo se guarda:

| Orden | Bloque | Qué tiene |
|---|---|---|
| — | Encabezado | Título 1 "Color y logo" y debajo: "Sube tu logo, elige tu color y revisa cómo se ve antes de guardar. Los avisos y los colores de riesgo no cambian." |
| 1 | Card "Logo" | Texto: dónde aparece y qué conviene (horizontal, fondo transparente, al menos 320 px de ancho; se muestra a 32 px de alto). Un espacio "Para fondo claro": lienzo de 120 px de alto en blanco con el logo a 32 px, o `image` 20 px y "Sin logo". Debajo, nombre y tamaño en Caption `tabular-nums`, y los links "Cambiar" (`upload`) y "Quitar" (`trash-2`, `--color-action-danger`); sin logo, botón secundario "Subir logo". Al pie, los formatos como en § Adjuntos (chips y "hasta 1 MB", del catálogo) |
| 1b | Versión oscura (plegada) | Con logo claro, el link "Agregar una versión para fondo oscuro" y el Caption "Solo si tu logo no se lee sobre fondo oscuro. Si no la agregas, se usa la misma." Al abrirlo (o si ya existe), un segundo espacio igual con el lienzo en `--color-neutral-900`, marcado "(opcional)" |
| 2 | Card "Color de marca" | Texto: "Se usa en botones, enlaces, menú y selección. Elige uno solo." Arriba, **Colores de tu logo** (ver abajo). Debajo, el campo: una muestra de 44 px (`--control-height-touch`, `--radius-md`) que abre la paleta del sistema y un input de código (`#RRGGBB`, en mayúsculas, `tabular-nums`) con la ayuda "Código de 6 caracteres, como #0F766E". Si hay colores sugeridos, el label pasa de "Color" a "Otro color". Debajo del campo, los avisos (`aria-live="polite"`) |
| 3 | Card "Así se verá Norvia" | Vista previa con su propio modo, elegido con dos radios "Claro" y "Oscuro" a la derecha del título: un menú angosto (logo, empresa y un ítem actual) y una pantalla de ejemplo con botón principal y secundario, input con foco, checkbox marcado y link. Al pie, separada por una línea punteada `--color-border-strong`, la franja "Estos no cambian con tu color": un badge de éxito, las cuatro etiquetas de riesgo y un aviso info. En la vista Oscuro, sin versión oscura se muestra el logo claro |
| — | Acciones | Caption con `clock` 16 px "Las demás personas lo verán la próxima vez que abran Norvia.", el link "Cancelar" y el botón principal "Guardar cambios", deshabilitado mientras no haya cambios. En celular, a todo el ancho y apilados |
| — | Fila "Tema de Norvia" | **No es una card.** Debajo de las acciones, separada por un borde superior `--color-border-default`: "Tema de Norvia" (Label), "Quita el color y los logos. Todas las personas verán Norvia con su violeta." (Caption secundario) y el botón secundario "Volver al tema de Norvia" (`rotate-ccw`). Solo aparece si hay algo guardado, porque no se guarda con los demás cambios |

**Colores de tu logo.** Al subir el logo para fondo claro, la web saca sus colores principales: dibuja la imagen en
pequeño, cuenta los píxeles opacos por grupos de color, descarta el blanco del fondo y los tonos casi iguales, y pone
primero los que tienen color. Muestra hasta 4 como botones secundarios con una muestra de 16 px y el código; el
elegido queda con `aria-pressed="true"`, `--color-bg-selected` y borde y texto `--color-text-selected`. **No se aplica
solo:** la persona elige. Mientras calcula: "Buscando los colores de tu logo…"; sin logo: "Sube tu logo y te sugerimos
sus colores."; si no encuentra (logo blanco, negro o transparente): "No encontramos colores en tu logo. Elige uno
abajo." Todo en Caption secundario. Es solo una ayuda del front: no se guarda nada más que el color (D31).

**Avisos del color** (debajo del campo; pueden aparecer varios):

| Cuándo | Tipo | Título | Texto |
|---|---|---|---|
| Sin color guardado | — | — | Caption "Usas el tema de Norvia." El campo muestra el violeta |
| Color claro (botón con texto oscuro) | Info | Tu color es claro | Los botones llevan texto oscuro para que se lean. |
| Tono medio (se ajusta el 600) | Advertencia | Ajustamos tu color para que sea legible | Los botones usan un tono un poco más oscuro: [muestra y código del elegido] → [muestra y código del usado]. |
| Parecido a avisos o riesgo | Advertencia | Tu color se parece a los de avisos o riesgo | Revisa en la vista previa que se distinga de ellos. Puedes guardarlo igual. |
| Botón poco visible en oscuro | Info | En modo oscuro, los botones se distinguen poco del fondo | Revisa la vista previa en Oscuro. Puedes guardarlo igual. |
| Casi sin intensidad | Info | Norvia se verá en grises | Tu color casi no tiene intensidad, así que sus tonos salen grises. |
| Código inválido (al salir del campo) | Error del campo | — | Escribe un código de 6 caracteres, como #0F766E. |

Ningún aviso impide guardar (RN-98). Las condiciones son las de "Color exacto" y "Casos especiales".

**Cómo se guarda**

- **Un solo "Guardar cambios"** para el color y los logos. Un logo elegido se ve en la vista previa antes de subirse; al
  guardar, la web manda el color, sube los logos nuevos y desactiva los quitados (18 § HU-121).
- **Mientras se edita, solo cambia la vista previa.** El menú, el botón "Guardar cambios" y el resto de la app mantienen lo
  guardado. Al guardar, la app de quien configura toma el nuevo color y logo; las demás personas, al volver a abrir Norvia.
- **Éxito:** aviso de éxito arriba de los bloques: "Guardamos el color y el logo" · "Las demás personas los verán la
  próxima vez que abran Norvia."
- **Falla una parte:** aviso de error "Guardamos el color, pero no el logo" · "Revisa tu conexión y vuelve a intentarlo."
  con el botón secundario "Reintentar"; lo elegido no se pierde.
- **Logo no válido:** aviso de error en la card "Logo": "No se pudo usar «{archivo}»" · "Sube una imagen PNG, JPG o WebP
  de hasta 1 MB." (formatos y tamaño del catálogo). No cambia lo que había.
- **Salir sin guardar** ("Volver", "Cancelar" o el menú, con cambios): diálogo de peligro "¿Salir sin guardar el color y
  el logo?" · "Lo que cambiaste se pierde." · "Salir sin guardar" (§ Diálogo de confirmación).
- **Volver al tema de Norvia:** diálogo normal, no de peligro (se puede volver a personalizar): "¿Volver al tema de
  Norvia?" · "Se quitan el color y los logos de {empresa} para todas las personas." · "Volver al tema de Norvia". Al
  confirmar, aviso de éxito "Volviste al tema de Norvia".
- **Cargando y error al cargar:** skeleton con la forma de los tres bloques, y "No se pudo cargar el color y el logo" con
  "Reintentar" (§ Estados de pantalla).

**Dónde se ve el logo** (§ Menú lateral y § Layouts y navegación): en el menú lateral reemplaza la palabra "Norvia" sobre
el nombre de la empresa, hasta 32 px de alto y 160 px de ancho (`object-fit: contain`, alineado a la izquierda); el nombre
sigue escrito, porque una persona puede trabajar en varias empresas. En la barra superior de celular va a 24 px de alto
(hasta 120 px de ancho) en lugar del nombre. En modo oscuro se usa la versión oscura si existe. El texto alternativo es
el nombre de la empresa.

### Empresas registradas (plataforma, HU-024)

Pantalla `/empresas` para `admin_plataforma` y `soporte_plataforma` al ancho general (`--layout-max-width`). Es un destino del menú de plataforma, así que no lleva "Volver". Título "Empresas" (el nombre del menú) y la descripción "Las empresas registradas en Norvia y su uso general, sin acceso a su información de seguridad y salud.":

- **Indicadores arriba:** dos `<Indicador>` (`Empresas registradas` y `Personas con acceso vigente`, adaptados cuando hay búsqueda).
- **Búsqueda:** campo `Buscar` por nombre o rubro con espera tras dejar de escribir.
- **Tabla:** empresa (en celular incluye rubro, fecha de registro y conteo debajo), rubro (`Sin rubro` en secundario si falta), badge de estado (`Activa` éxito, `Suspendida` advertencia, `Inactiva` neutro), fecha de registro y `vinculosActivos` en `tabular-nums`. Nunca muestra datos SST.
- **Estados:** cargando, vacío inicial, sin resultados para la búsqueda y error con "Reintentar".

### Auditoría de acciones (empresa, HU-099)

Pantalla `/auditoria` de solo lectura para `admin_empresa` y `responsable_sst` al ancho general (`--layout-max-width`). Es un destino del menú (grupo "Empresa"), así que no lleva "Volver". Título "Auditoría" (el nombre del menú):

- **Filtros:** barra con `Buscar` (con espera de 300 ms tras dejar de escribir), `Módulo / entidad` (`CampoSelect` con opción `Todas`), y rango `Desde` / `Hasta` (`CampoFecha` en hora de Honduras con validación `hasta >= desde`).
- **Tabla cronológica:** del registro más reciente al más antiguo, mostrando fecha/hora en `tabular-nums`, badge de acción, quién (`actorNombre` y correo) y entidad con enlace directo al elemento afectado cuando aplica y fragmentos legibles del `detalle`.
- **Paginación y estados:** paginación inferior cuando supera una página, estados de carga, vacío inicial, vacío filtrado con "Quitar filtros" y error con "Reintentar".

---

## Pendientes

- **Organización en Figma** (paso 2): estructura del archivo y variables.
- **Breakpoints** exactos de celular / tablet / escritorio.
- **Modo oscuro:** valores definidos (ver sección); falta revisar todas las pantallas en oscuro antes de lanzarlo, después del primer entregable.
- **Personalización por empresa:** estrategia, almacenamiento y pantalla definidos (ver sección; HU-121, E2). Falta implementarla.
