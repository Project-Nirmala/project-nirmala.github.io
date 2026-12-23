pkgname=nirmala-kernel
pkgver=0.9
pkgrel=43
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r43.tar.gz"
sha256="abfa6cdec6cb514745cd085879e87ace4cd4487239a1e5209a2746f4336b4ad7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
