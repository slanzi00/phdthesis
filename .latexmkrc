# latexmk configuration for the PhD thesis
# Usage:  latexmk          (single build)
#         latexmk -pvc     (rebuild on every save)
#         latexmk -c       (remove auxiliary files)

@default_files = ('main.tex');

# pdfLaTeX (style.sty uses fontenc T1 + lmodern).
# -shell-escape is required by minted and gnuplottex.
$pdf_mode = 1;
$pdflatex = 'pdflatex -shell-escape -interaction=nonstopmode -file-line-error -synctex=1 %O %S';

# biblatex backend. On this Mac the universal biber launcher in TeX Live
# fails (lipo error), so prefer the arm64 slice extracted to ~/.local/bin.
my $local_biber = "$ENV{HOME}/.local/bin/biber";
$biber = (-x $local_biber ? $local_biber : 'biber') . ' %O %S';
$bibtex_use = 2;

# Extra files to remove with `latexmk -c`
$clean_ext .= ' %R.run.xml %R.bbl %R.synctex.gz %R.gnuploterrors %R-gnuplottex-fig*.* _minted-%R _minted';

# gnuplottex re-runs gnuplot (and epstopdf) on every pdflatex pass, and the
# resulting EPS/PDF files embed timestamps and random IDs. latexmk would see
# them as "changed" forever and stop with "needed too many passes".
# For those generated figures, use the checksum of the .gnuplot script that
# produces them instead: they count as changed only when the plot code does.
{
    no warnings 'redefine';
    my $orig_checksum = \&get_checksum_md5;
    *get_checksum_md5 = sub {
        my $file = shift;
        if ( $file =~ /^(.*-gnuplottex-fig\d+)(?:-eps-converted-to)?\.(?:eps|pdf|tex|png|svg)$/ ) {
            my $script = "$1.gnuplot";
            return $orig_checksum->($script) if -e $script;
        }
        return $orig_checksum->($file);
    };
}
