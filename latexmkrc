# Build with XeLaTeX by default (`latexmk`)
$pdf_mode = 5;
@default_files = ('supplementary.tex');

# Clean custom list-of-notes (.lon) alongside standard auxiliary files
$clean_ext .= ' %R.lon %R.bbl %R.run.xml';
