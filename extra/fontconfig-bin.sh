pkgname=fontconfig-bin
handle=fontconfig
pkgver=2.14.2
pkgrel=1
pkgdesc="Font discovery and configuration library (static) (prebuilt)"
depends="freetype expat"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-fontconfig-2.14.2-1/fontconfig-2.14.2-1-x86_64.tar.gz"
sha256="984c9996cab83ad52a710a468a69fc82ecaadd1b784312247e2e82920722e326"

build() {
    :
}

package() {
    cp -R "$srcdir/fontconfig-2.14.2-1/." "$pkgdir/"
}
