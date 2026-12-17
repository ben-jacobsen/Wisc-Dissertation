# Build settings, used both locally and by Overleaf. LuaLaTeX is required for
# accessible math.
$pdf_mode = 4;

# Tagging works best with LaTeX 2026-06-01 or newer. If the installed release is
# older, use the development version that ships with TeX Live (lualatex-dev).
my $engine = 'lualatex';
my $kernel = `kpsewhich latex.ltx`;
chomp $kernel;
if ( $kernel && open( my $fh, '<', $kernel ) ) {
    local $/;
    if ( <$fh> =~ /\\edef\\fmtversion\s*%?\s*\{(\d{4}-\d\d-\d\d)\}/
        && $1 lt '2026-06-01' && `kpsewhich -progname=lualatex-dev latex.ltx` =~ /latex-dev/ ) {
        $engine = 'lualatex-dev';
    }
    close $fh;
}
$lualatex = "$engine -interaction=nonstopmode %O %S";
