pkgname=nirmala-core
pkgver=0.9
pkgrel=47
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r47.tar.gz"
sha256="c32720fcbc32c31392acdce01851a0230aa3136edf51b3a19513e7624d415460"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
