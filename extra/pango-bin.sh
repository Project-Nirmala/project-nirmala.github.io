pkgname=pango-bin
handle=pango
pkgver=1.50.14
pkgrel=1
pkgdesc="International text layout and rendering library (static) (prebuilt)"
depends="glib cairo freetype fontconfig fribidi harfbuzz"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-pango-1.50.14-1/pango-1.50.14-1-x86_64.tar.gz"
sha256="4b63d2de51f349cd630d138c9905960f2bcfa9ddad835c26dbffdb5598f9bb3f"

build() {
    :
}

package() {
    cp -R "$srcdir/pango-1.50.14-1/." "$pkgdir/"
}
