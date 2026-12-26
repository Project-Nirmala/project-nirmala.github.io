pkgname=oksh-bin
pkgver=0.9
pkgrel=51
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r51.tar.gz"
sha256="4f7015b5f7f6be912b14c4f1fac3275024c135b892515a38a6af9f8f081dd230"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
