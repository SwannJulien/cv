# CV Swann Julien

CV en HTML/CSS, en español e inglés, exportable a PDF A4.

## Estructura

- `cv_es.html`: versión española (con foto)
- `cv_en.html`: versión inglesa (sin foto)
- `styles.css`: hoja de estilos común a las dos versiones
- `foto.jpg`: foto de la versión española
- `dist/`: PDF generados (no se versionan)

## Editar

Abre el HTML en Chrome, edita el texto y recarga la página.

Los colores, la fuente y los espacios están en las variables al principio de `styles.css`.
Cada puesto es un bloque `<div class="entry">`, que puedes copiar y pegar.

## Ver los saltos de página

En Chrome, pulsa `Ctrl+P`. La vista previa muestra las páginas A4 exactamente como saldrán en el PDF.

## Generar los PDF

```bash
make            # genera los dos PDF en dist/
make es         # solo la versión española
make CHROME=chromium   # si tu navegador es Chromium
```

Sin `make`: `Ctrl+P` en Chrome, destino «Guardar como PDF», desmarca «Encabezados y pies de página» y marca «Gráficos de fondo».
