# Run latexmk from this template directory on macOS or Windows.
# XeLaTeX handles the English and Korean system fonts. Biber is selected by biblatex.
$pdf_mode = 5;
@default_files = ('main.tex');
$out_dir = 'build';
$aux_dir = 'build';

# nomencl's .nlo -> .nls build step. Perl's argument list form is portable
# and keeps paths containing spaces intact on Windows and macOS.
add_cus_dep('nlo', 'nls', 0, 'build_nomenclature');
sub build_nomenclature {
    return system('makeindex', "$_[0].nlo", '-s', 'nomencl.ist', '-o', "$_[0].nls");
}
