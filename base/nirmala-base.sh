pkgname=nirmala-base
pkgver=0.9
pkgrel=51
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r51.tar.gz"
sha256="00cbfcffa1062d393f19af0438e295586e5ec08e1b9597d7ce27bb7be292ed8c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
