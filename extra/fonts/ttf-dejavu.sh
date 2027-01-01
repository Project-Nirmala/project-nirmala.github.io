pkgname=ttf-dejavu
pkgver=2.37
pkgrel=2
pkgdesc="DejaVu Sans and Sans Mono fonts"
depends="bzip2"
source="https://github.com/dejavu-fonts/dejavu-fonts/releases/download/version_2_37/dejavu-fonts-ttf-2.37.tar.bz2"
sha256="fa9ca4d13871dd122f61258a80d01751d603b4d3ee14095d65453b4e846e17d7"

build() {
    :
}

package() {
    cd "$srcdir/dejavu-fonts-ttf-2.37"
    mkdir -p "$pkgdir/usr/share/fonts/dejavu" "$pkgdir/usr/share/licenses/ttf-dejavu"
    for style in Sans Sans-Bold Sans-Oblique Sans-BoldOblique SansMono SansMono-Bold SansMono-Oblique SansMono-BoldOblique; do
        cp "ttf/DejaVu$style.ttf" "$pkgdir/usr/share/fonts/dejavu/"
    done
    cp LICENSE "$pkgdir/usr/share/licenses/ttf-dejavu/"
}
