pkgname=nirmala-core
pkgver=0.9
pkgrel=47
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r47.tar.gz"
sha256="3b3568e8587127e2a308b0cacb13bcac69cf75e54b730dc160f50d9520071b66"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
