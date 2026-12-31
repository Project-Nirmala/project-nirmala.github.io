pkgname=pixman-bin
handle=pixman
pkgver=0.38.4
pkgrel=1
pkgdesc="Low-level pixel manipulation library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-pixman-0.38.4-1/pixman-0.38.4-1-x86_64.tar.gz"
sha256="b2534e8c8bc36e15d4cc0eb7f8c091c43b5d01dcc9943687253e88a9ea90c0c1"

build() {
    :
}

package() {
    cp -R "$srcdir/pixman-0.38.4-1/." "$pkgdir/"
}
