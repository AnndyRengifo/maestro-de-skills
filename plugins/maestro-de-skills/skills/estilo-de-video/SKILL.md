---
name: estilo-de-video
description: Puerta de estilo obligatoria antes de cualquier video, animación, reel, motion graphics, explainer o intro. Úsala SIEMPRE que el usuario pida o se vaya a producir un video o animación (Remotion, HyperFrames, animation-styles, video-use, OpenMontage, Canva, Three.js, GSAP, Manim): primero pregunta qué estilo visual quiere y luego enruta a la herramienta que lo dibuja. Incluye recetas para ink-wash, isometric, three.js-3d, mosaic y neon-synth, que animation-styles no trae.
---
<!-- maestro-de-skills · creado por AnndyRengifo · https://github.com/AnndyRengifo -->

# Estilo de video: preguntar antes de animar

## Regla
Antes de escribir guion visual, código de animación o renderizar, pregunta el estilo. Excepciones: el usuario ya lo nombró, está editando metraje real sin capa gráfica (cortes, subtítulos, color), o es una tarea sin supervisión (entonces elige el que mejor encaje y dilo).

Pregunta una sola vez, con la herramienta de preguntas si existe (AskUserQuestion; máximo 4 opciones por pregunta, así que haz 2 preguntas o deja "Otro"), si no en texto. Ofrece 3–4 estilos recomendados para el tema más "ver todos". Pregunta junto al estilo, en la misma ronda, solo lo que falte de: formato (9:16, 16:9, 1:1, 4:5) y duración.

## Catálogo recomendado (ofrécelos primero)
| Estilo | Herramienta | Notas |
|---|---|---|
| ink-wash | receta abajo (Remotion/SVG) | sumi-e: tinta negra que se difunde sobre papel arroz |
| pixel-art | `animation-styles` (pixel art) | |
| isometric | receta abajo | |
| three.js-3d | receta abajo (Three.js / react-three-fiber en Remotion o HyperFrames) | |
| blueprint | `animation-styles` (blueprint) | |
| mosaic | receta abajo | |
| paper-cutout | `animation-styles` (papercut, cut-out collage, paper pop-up) | |
| claymation | `animation-styles` (claymation) | |
| neon-synth | receta abajo | synthwave |
| watercolor | `animation-styles` (watercolour) | |

Más estilos: `animation-styles` trae 39 (`npm run list` en su carpeta): whiteboard, chalkboard, ukiyo-e, low-poly, hologram HUD, stained glass, silent film… Referencias de prompts: `~/.claude/referencias/awesome-opus5-5-videos/`.

## Enrutamiento tras elegir estilo
- Corto de estilo dibujado en código (≤ 30 s, sin voz) → `animation-styles`.
- Video con narración, escenas y marca → `remotion:*` o `hyperframes` (HTML+GSAP), aplicando el estilo elegido.
- Editar metraje grabado → `video-use`, `it-reelsmaker`, Herk Edit Kit (si está instalado en `~/herramientas-video/herk-edit-kit`).
- Producción completa con pipeline (guion → assets → render) → OpenMontage o claude-code-video-toolkit, si están instalados (por ejemplo en `~/herramientas-video/`): abre Claude Code dentro de esa carpeta.
- Clip generado por IA (no código) → `social-media-skills:ai-video`.

## Recetas de los 5 estilos que faltan en animation-styles
Todas en código (SVG/canvas/WebGL), sin modelos de imagen. Mueve solo transform/opacity; interpola con springs suaves.

**ink-wash (sumi-e)**: fondo papel arroz (#f3ecdc con ruido `feTurbulence` baseFrequency≈0.9, opacidad 0.15). Trazos negros con `feTurbulence`+`feDisplacementMap` (scale 6–12) y `feGaussianBlur` en el borde para el sangrado; revelar con `stroke-dashoffset`. Grises por capas de opacidad (0.15/0.35/0.8). Un sello rojo (#b5332a) como único color. Ritmo lento, mucho espacio vacío.

**isometric**: proyección 2:1 (ángulos 30°): x' = (x−y)·cos30, y' = (x+y)·sin30 − z. Bloques con tres caras (top claro, izquierda media, derecha oscura del mismo tono). Paleta pastel de 4–5 colores + sombra suave. Entradas que caen desde arriba en z con rebote, cámara fija, sin perspectiva.

**three.js-3d**: `@remotion/three` (o `<canvas>` con three en HyperFrames). Iluminación de 3 puntos, `MeshStandardMaterial` con roughness 0.4, sombras suaves, niebla ligera. Cámara en órbita lenta derivada del frame (`useCurrentFrame`), nunca de `requestAnimationFrame`, para que el render sea determinista.

**mosaic**: imagen o escena dividida en teselas (cuadradas o Voronoi) con juntas de 2 px color mortero. Cada tesela toma el color medio de su celda y entra con retardo por distancia al centro (stagger radial). Ligero bisel con gradiente por tesela.

**neon-synth (synthwave)**: fondo degradado #0b0221 → #2d0b4e, sol con franjas horizontales (#ff2a6d → #ffb800), rejilla en perspectiva que avanza (líneas #05d9e8). Glow: duplicar trazo con `feGaussianBlur` stdDeviation 4–8 debajo del trazo nítido. Tipografía display cromada o con contorno neón; parpadeo sutil en el título.

Cierre: entrega el MP4 o el proyecto, y ofrece rehacerlo en otro estilo con la misma historia.
