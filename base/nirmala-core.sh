pkgname=nirmala-core
pkgver=0.1
pkgrel=64
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r64.tar.gz"
sha256="e8bfb9dd3b55e1806487524caf90dfdf8eed324b04a533133a136842069ebc4c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
