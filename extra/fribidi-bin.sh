pkgname=fribidi-bin
handle=fribidi
pkgver=1.0.16
pkgrel=1
pkgdesc="Unicode bidirectional algorithm library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-fribidi-1.0.16-1/fribidi-1.0.16-1-x86_64.tar.gz"
sha256="2279856c2529d977e59344f400df7c5b029cdc6092962f4bfaed9277cbaca6d2"

build() {
    :
}

package() {
    cp -R "$srcdir/fribidi-1.0.16-1/." "$pkgdir/"
}
