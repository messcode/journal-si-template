# Journal Supplementary Information Template (LaTeX / XeLaTeX)

A clean, self-contained **Nature-portfolio style** LaTeX template for **Supplementary Information (SI)** documents, ready for local `latexmk` compilation and direct upload to **Overleaf**.

## Highlights

- **Clean Sans-Serif + OpenType Math Typography**: Uses `TeX Gyre Heros` (Helvetica metric clone) paired with `TeX Gyre Termes Math` under XeLaTeX, with deep maroon section accents.
- **Unified Table of Contents**: Single **Table of Contents** page automatically indexing three distinct sub-lists (`Supplementary Notes`, `Supplementary Figures`, and `Supplementary Tables`) with dotted leaders and clickable links.
- **One-Line Prefix Style Toggle**: Switch figure/table numbering across journal conventions via a single command in `supplementary.tex`:
  ```latex
  \siprefixstyle{supplementary} % Default: "Supplementary Figure 1" / "Supplementary Table 1"
  % \siprefixstyle{plain}       % Classic: "Figure 1" / "Table 1"
  % \siprefixstyle{short}       % Compact: "Figure S1" / "Table S1"
  ```
  Captions, TOC sub-headings, TOC column widths, and inline cross-reference macros (`\suppfigref{}`, `\suppfigsref{}{}`, `\tabref{}`) update automatically.
- **Structured Notes, Figures & Multi-Page Tables**:
  - `\suppnote{Title}{Body}` macro with built-in TOC registration, hyperlinks, and `amsthm` environments (`Theorem`, `Proposition`, `Lemma`, `Corollary`, `Definition`, `Remark`, `Proof`).
  - One-page-per-figure `[H]` layout keeping each supplementary figure and its full legend together on a single page, while `[Short title]` keeps TOC entries concise.
  - `booktabs` + `longtable` templates with automatic `Continued on next page` headers/footers.
- **Out-of-the-Box Bibliography**: Uses standard TeX Live `naturemag.bst` + `refs.bib`—no custom external scripts required.

## Repository Structure

```text
.
├── supplementary.tex                 # Main XeLaTeX Supplementary Information source
├── refs.bib                          # BibTeX bibliography database
├── latexmkrc                         # Configures latexmk to run XeLaTeX automatically
├── Makefile                          # Optional `make` / `make clean` shortcuts
└── suppfigures/                      # Folder for supplementary figure assets
    ├── supp_fig1_scaling.png         # Synthetic placeholder figure 1
    └── supp_fig2_ablation.png        # Synthetic placeholder figure 2
```

## Quick Start

### 1. Create a New SI Repository from This Template
Click **Use this template** on GitHub (or via GitHub CLI):
```bash
gh repo create my-paper-si --template journal-si-template --private --clone
```

### 2. Build Locally
Requires a standard TeX Live / MacTeX / MiKTeX installation with `xelatex` and `latexmk`:
```bash
latexmk
```
This compiles `supplementary.pdf` (running XeLaTeX and BibTeX automatically). To clean auxiliary files:
```bash
latexmk -c
```

### 3. Build on Overleaf
1. Upload the repository `.zip` (or import directly from GitHub) into Overleaf.
2. Open **Menu → Settings → Compiler** and select **XeLaTeX**.
3. Click **Recompile**.

## Common Macros

| Macro | Output (`supplementary` default) | Output (`plain`) | Output (`short`) |
| --- | --- | --- | --- |
| `\suppnote{Title}{...}` | **Supplementary Note 1: Title** (+ TOC entry) | Same | Same |
| `\suppnoteref{note:id}` | **Supplementary Note 1** | **Supplementary Note 1** | **Supplementary Note 1** |
| `\suppfigref{fig:id}` | **Supplementary Fig. 1** | **Fig. 1** | **Fig. S1** |
| `\suppfigsref{fig:a}{fig:b}` | **Supplementary Figs. 1 and 2** | **Figs. 1 and 2** | **Figs. S1 and S2** |
| `\tabref{tab:id}` | **Supplementary Table 1** | **Table 1** | **Table S1** |
| `\mainfig{2a}` | **main text Fig. 2a** | **main text Fig. 2a** | **main text Fig. 2a** |
| `\maintab{1}` | **main text Table 1** | **main text Table 1** | **main text Table 1** |

## License

Released under the [MIT License](LICENSE).
