pkgname=nirmala-core
pkgver=0.1
pkgrel=63
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r63.tar.gz"
sha256="895729041d8d0451d849c89c7b3baead56ef47339364541a50e47872d2223913"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
