pkgname=atk-bin
handle=atk
pkgver=2.38.0
pkgrel=1
pkgdesc="Accessibility toolkit library (static) (prebuilt)"
depends="glib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-atk-2.38.0-1/atk-2.38.0-1-x86_64.tar.gz"
sha256="4411adf9754fd3216d2bf054f6d54f28572a273724a27572b7b77d234578ee83"

build() {
    :
}

package() {
    cp -R "$srcdir/atk-2.38.0-1/." "$pkgdir/"
}
