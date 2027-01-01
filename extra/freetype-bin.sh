pkgname=freetype-bin
handle=freetype
pkgver=2.13.3
pkgrel=1
pkgdesc="Font rasterization library (static) (prebuilt)"
depends="zlib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-freetype-2.13.3-1/freetype-2.13.3-1-x86_64.tar.gz"
sha256="e68962c8ed92c3d3550c29577578ee9a0e07507e4daf272101a5c6a4d986825b"

build() {
    :
}

package() {
    cp -R "$srcdir/freetype-2.13.3-1/." "$pkgdir/"
}
