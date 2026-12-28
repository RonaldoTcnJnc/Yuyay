# Informe técnico en LaTeX — Yuyay (`Anexo 01 · ICACIT – UNSAAC`)

Estructura modular en **`docs/informe_latex/`**, separada del código Flutter.

## Archivos
- `main.tex` — Configuración general (A4, 11 pt, Arial/Helvetica, interlineado 1.15, márgenes 2.5 cm, índice y encabezados).
- `secciones/` — Un archivo `.tex` por sección para editar sin conflictos entre integrantes:
  - `01_portada.tex`
  - `02_resumen.tex`
  - `04_introduccion.tex`
  - `05_metodologia.tex`
  - `06_desarrollo.tex`
  - `07_resultados.tex`
  - `08_conclusiones_recomendaciones.tex`
  - `10_referencias.tex`
  - `11_anexos.tex` *(incluye Anexo B y Anexo C de uso de IA)*

## Cómo compilar

```bash
cd docs/informe_latex
latexmk -pdf main.tex
```

O con `pdflatex` (ejecutar dos veces para actualizar el índice):

```bash
pdflatex main.tex
pdflatex main.tex
```

> Busca los marcadores `\todo{...}` en rojo para completar los resultados finales, capturas, diagramas C4 y firmas.
