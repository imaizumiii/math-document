$project_root = `pwd`;
chomp($project_root);
$ENV{'TEXMFVAR'} = "$project_root/build/texmf-var";
$ENV{'TEXMFCACHE'} = "$project_root/build/texmf-var";

$pdf_mode = 4;
$lualatex = 'lualatex -interaction=nonstopmode -file-line-error %O %S';
$bibtex_use = 2;
$biber = 'biber %O %B';

$out_dir = 'build';
$aux_dir = 'build';

@default_files = ('main.tex');
