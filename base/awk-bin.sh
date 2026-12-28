pkgname=awk-bin
pkgver=0.1
pkgrel=62
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r62.tar.gz"
sha256="b278b46bd10fb5b43698f69c0289559d9b5a08c50e34e95b01a8fd1c3a58ae87"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
