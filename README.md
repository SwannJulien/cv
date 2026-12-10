# CV Swann Julien

CV in HTML/CSS, in Spanish and English, exportable to A4 PDF.

## Structure

- `cv_es.html`: Spanish version (with photo)
- `cv_en.html`: English version (without photo)
- `styles.css`: stylesheet shared by both versions
- `foto.jpg`: photo for the Spanish version
- `dist/`: generated PDFs (not under version control)

## Editing

Open the HTML file in Chrome, edit the text and reload the page.

Colors, font and spacing are set in the variables at the top of `styles.css`.
Each position is a `<div class="entry">` block, which you can copy and paste.

## Checking page breaks

In Chrome, press `Ctrl+P`. The preview shows the A4 pages exactly as they will appear in the PDF.

## Generating the PDFs

```bash
make            # generates both PDFs in dist/
make es         # Spanish version only
make CHROME=chromium   # if your browser is Chromium
```

Without `make`: press `Ctrl+P` in Chrome, set the destination to "Save as PDF", uncheck "Headers and footers" and check "Background graphics".
