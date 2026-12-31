pkgname=libiconv-bin
handle=libiconv
pkgver=1.19
pkgrel=1
pkgdesc="GNU character set conversion library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-libiconv-1.19-1/libiconv-1.19-1-x86_64.tar.gz"
sha256="055e69f5fe21efe8034786d36c8bd0490ff669dc6f8de707676e7b628fd29e35"

build() {
    :
}

package() {
    cp -R "$srcdir/libiconv-1.19-1/." "$pkgdir/"
}
