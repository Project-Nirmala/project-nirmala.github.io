pkgname=nirmala-core
pkgver=0.1
pkgrel=62
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r62.tar.gz"
sha256="0054d456a18b37cfc682a48c3b0fc5ed65068b56e677a6caf4f73a6397ca1f0b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
