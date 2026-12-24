pkgname=nirmala-core
pkgver=0.9
pkgrel=1
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r1.tar.gz"
sha256="f9ae68ef2964c28d48cb261decc4ba4d5a7204be12ffd93f6c69f6089878b875"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
