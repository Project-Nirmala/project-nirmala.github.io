pkgname=nirmala-kernel
pkgver=0.9
pkgrel=52
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r52.tar.gz"
sha256="59b117f4e485c8373cb81d7c7bc0ad3e05a0c2e99ae83d65357916459d21ba51"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
