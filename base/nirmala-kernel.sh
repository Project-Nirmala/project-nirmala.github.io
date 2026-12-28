pkgname=nirmala-kernel
pkgver=0.9
pkgrel=61
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r61.tar.gz"
sha256="46aa35e65476ff9ebb5f67f7842197f76015399923a74a6948f03192555bc90d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
