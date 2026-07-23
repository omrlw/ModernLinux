# Referencias oficiales de iconos

Esta carpeta contiene referencias publicadas por cada proveedor. No se leyó
ningún icono instalado en el equipo, ningún tema de Plasma y ningún archivo de
MacTahoe o Breeze local.

## Estructura

- `originales/`: archivo oficial sin redibujar ni recolorear.
- `cuadrados/`: PNG de 1024 × 1024 preparados para importar a Figma.
- `sources.json`: URL exacta, proveedor, resolución y hash del original.
- `SHA256SUMS`: hashes de originales, conversiones y vista previa.
- `preview.png`: hoja de contacto para revisión visual.

Los PNG cuadrados son archivos de trabajo, no nuevos originales. Los iconos
que ya eran cuadrados y medían 1024 px se conservaron completos. Los SVG y los
recursos transparentes se centraron proporcionalmente dentro de un lienzo
transparente de 1024 px. Figma se decodificó desde el `icon.icns` incluido en
su instalador oficial de macOS. Los recursos menores de Affinity, Shelly y
Steam se ampliaron sin inventar detalle.

## Inventario

| Aplicación | Fuente oficial | Original | Criterio |
|---|---|---:|---|
| Affinity | Sitio actual de Affinity/Canva | 192 × 192 PNG | Identidad vigente de la app unificada. |
| ChatGPT | Ficha de App Store publicada por OpenAI | 1024 × 1024 PNG | Recurso oficial de aplicación. |
| DaVinci Resolve | Mac App Store, Blackmagic Design | 1024 × 1024 PNG | Icono macOS actual. |
| Discord | Ficha de App Store publicada por Discord Inc. | 1024 × 1024 PNG | Recurso oficial de aplicación. |
| Dolphin | Código fuente oficial de KDE | SVG | Icono nativo de Dolphin. |
| Figma | Instalador oficial de macOS | ICNS, capa 1024 | Icono real de la app de escritorio. |
| Ghostty | Repositorio oficial | 1024 × 1024 PNG | AppIcon macOS principal. |
| Google Chrome | Sitio oficial de Chrome | SVG | Logomark oficial M100. |
| Shelly | Repositorio oficial de Seafoam Labs | 256 × 256 PNG | Icono de Shelly ALPM, no Shelly Smart Home. |
| Steam | Paquete Linux oficial de Valve 1.0.0.87 | 256 × 256 PNG | Icono exacto del cliente de escritorio. |
| System Settings | Repositorio oficial Breeze Icons de KDE | SVG | Icono nativo de Configuración del sistema. |
| Telegram | Mac App Store, Telegram Messenger LLP | 1024 × 1024 PNG | Icono macOS actual. |
| Visual Studio Code | Kit de marca oficial de Microsoft | SVG | Icono estable aprobado; Code OSS fue retirado. |
| Zen Browser | Repositorio oficial | 1024 × 1024 PNG | `logo-mac.png` de la versión estable. |

## Flujo para Figma

Importa los archivos de `cuadrados/` en tu grid de 1024 × 1024. Conserva
`originales/` como fuente de verdad y exporta cualquier rediseño futuro a una
carpeta distinta, por ejemplo `finales/`.

Los nombres, logos e iconos siguen siendo propiedad de sus titulares. Antes
de distribuir un pack modificado con ModernLinux, hay que revisar las reglas
de marca y licencias de cada proveedor. Microsoft, por ejemplo, pide no
redibujar ni deformar el icono de Visual Studio Code.
