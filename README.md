## Compilation

Requires TeX Live (pdfLaTeX + biber), Python (for `minted`) and `gnuplot` (for `gnuplottex`).

```sh
latexmk        # produces main.pdf
latexmk -pvc   # recompiles on every save
latexmk -c     # removes auxiliary files
```

The options (`-shell-escape`, biber, `main.tex` as the root file) are in `.latexmkrc`.
Each chapter is in `chapters/` and is included in `main.tex` with `\import`.
