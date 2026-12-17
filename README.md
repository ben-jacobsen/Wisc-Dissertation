# Wisc PhD Dissertation Template

Doctoral dissertation template for the University of Wisconsin--Madison, designed to produce accessible (tagged) PDFs.

UW--Madison requires dissertations to meet WCAG 2.1 AA, with formal enforcement beginning April 26, 2027. The Graduate School does not check accessibility for you before you deposit. **This template handles the technical groundwork, but it cannot make a dissertation accessible on its own.** You still need to work through the [author checklist](#author-checklist).

This is a fork of the [template by Guanzhou Hu](https://github.com/WiscADSL/Wisc-Dissertation), itself based on the [original by William Benton](https://github.com/willb/wi-thesis-template). It follows the Graduate School's [Guide to Preparing your Doctoral Dissertation](https://grad.wisc.edu/academics/doctoral-guide/) (July 2026 version).

## Building

The template needs **LuaLaTeX** and **LaTeX 2026-06-01 or newer**.

**Overleaf:** upload the project, then choose *TeX Live 2026* and *LuaLaTeX* in the compiler settings. Tagging slows compilation, so long documents may time out on free accounts.

**Locally:** run `latexmk main.tex`. If your TeX Live 2026 has an older LaTeX release, `latexmkrc` switches to `lualatex-dev`, the newer version that ships with it.

**Faster drafts:** change `tagging = on` to `tagging = off` in `main.tex`. Always submit a version built with `tagging = on`.

Fix every LaTeX error, even if a PDF is produced: an error can silently damage the tags.

## Author checklist

- [ ] **Images:** every `\includegraphics` and `tikzpicture` has `alt={...}` saying what the reader should learn from it. Explain complex figures in the caption or text as well. Use `artifact` only for pure decoration.
- [ ] **No missing alt text:** `main.log` does not contain `Alternative text for graphic is missing`. LaTeX substitutes the file name, which *passes* automated checks but is useless to readers.
- [ ] **Tables:** headers are declared with `\tagpdfsetup{table/header-rows={1}}` (and `table/header-columns`). Avoid merged or empty cells, and never use an image of a table.
- [ ] **Headings:** use `\section`, `\paratitle`, etc., not bold text, and do not skip levels.
- [ ] **Color:** it is never the only way to tell things apart (also vary shape, line style, or labels). Contrast is at least 4.5:1 for text and 3:1 for graphics.
- [ ] **Links:** link text makes sense on its own, rather than "click here".
- [ ] **Math:** use real LaTeX math, not images.
- [ ] **Other languages:** if the dissertation is not in US English, change `lang` in `main.tex`.

## Checking your PDF

1. Run [veraPDF](https://verapdf.org/): `verapdf --flavour ua2 --format text -v main.pdf`
2. Listen to parts of it with a screen reader, such as [NVDA](https://www.nvaccess.org/) (free, Windows). Include a figure, a table, and an equation.
3. For help, contact UW--Madison's [Center for User Experience](https://go.wisc.edu/centerforux).

Passing veraPDF is necessary but not sufficient. It cannot tell whether alt text is useful, or whether content is missing from what a screen reader announces.

Some other checkers (including PAC) do not support PDF/UA-2, and Acrobat may flag correctly tagged math as an error. Do not use Acrobat's "autotag" feature, which replaces the tags made by LaTeX.

## Adding packages

Check the [LaTeX tagging status list](https://latex3.github.io/tagging-project/tagging-status/) first. Replacements for packages in earlier versions of this template:

| Instead of | Use |
|---|---|
| `memoir` class | `report` class (already set up) |
| `minted`, `listings` | `verbatim` environment or `\verbatiminput`; no syntax highlighting |
| `algorithm2e` | `algorithm` and `algpseudocode` (loaded) |
| `subcaption` | built-in `subfigure` environment with the same syntax |
| `caption` | built in; edit the caption section of `defs/thesisdefs.tex` |
| `enumitem` | nothing to load; options such as `\begin{enumerate}[label=(\alph*)]` work |
| `mdframed` | `tcolorbox` (partial support) |
| `amssymb`, `bm`, `eulervm` | `unicode-math` (loaded); `\bm` still works |
| `cite`, `chapterbib` | `natbib` (loaded) |
| `multirow`, `adjustbox`, `pdfpages` | no tested replacement; avoid if possible |

## Moving an existing dissertation to this version

1. Copy your chapters, figures, tables, and `.bib` file into this project.
2. Replace the packages listed above.
3. Change `\tightquote ... \endtightquote` to `\begin{tightquote} ... \end{tightquote}`.
4. Write `\defensedate` as MM/DD/YYYY.
5. Work through the author checklist.

`\separatorpage` and the `umiabstract` environment are gone. ProQuest now asks for the UMI abstract as text during submission.

---

Composed by [Guanzhou Hu](https://josehu.com) @ 2025

Original Copyright by William C. Benton
