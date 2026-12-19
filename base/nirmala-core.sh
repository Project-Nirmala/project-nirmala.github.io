pkgname=nirmala-core
pkgver=0.9
pkgrel=34
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r34.tar.gz"
sha256="5f0eb0ce81022172679ff75b597dcf83634f97f64a393ac217564092bb804bc2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
