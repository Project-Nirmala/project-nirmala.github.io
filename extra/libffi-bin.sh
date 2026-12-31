pkgname=libffi-bin
handle=libffi
pkgver=3.4.8
pkgrel=1
pkgdesc="Foreign function interface library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-libffi-3.4.8-1/libffi-3.4.8-1-x86_64.tar.gz"
sha256="5989dc421f9e719da22818d81dcdfb713ab9eda42e27b8377ca24bd693065408"

build() {
    :
}

package() {
    cp -R "$srcdir/libffi-3.4.8-1/." "$pkgdir/"
}
