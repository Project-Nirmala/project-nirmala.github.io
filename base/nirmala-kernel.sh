pkgname=nirmala-kernel
pkgver=0.9
pkgrel=47
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r47.tar.gz"
sha256="351739103da9439c99e1c15e9cd95cfdc31aeb3e379c2523ffb6f2930b46c60d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
