pkgname=expat-bin
handle=expat
pkgver=2.6.4
pkgrel=1
pkgdesc="Expat XML parser (static) and xmlwf built from source (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-expat-2.6.4-1/expat-2.6.4-1-x86_64.tar.gz"
sha256="172458ab3c1999603b9c73298ffa53fc56a2574a00597d1999bff1675cc7a29c"

build() {
    :
}

package() {
    cp -R "$srcdir/expat-2.6.4-1/." "$pkgdir/"
}
