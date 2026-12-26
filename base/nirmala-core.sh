pkgname=nirmala-core
pkgver=0.9
pkgrel=51
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r51.tar.gz"
sha256="e5009fd90651038f6df8fd68c6596da18a0b6c4da82c873aa86c2c0deba95536"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
