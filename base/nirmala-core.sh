pkgname=nirmala-core
pkgver=0.1
pkgrel=70
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r70.tar.gz"
sha256="1b4da5dd95dff16a1ccfba6f09441432d607abdf9d64d93b8bdfe72b89241265"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
