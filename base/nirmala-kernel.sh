pkgname=nirmala-kernel
pkgver=0.9
pkgrel=43
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r43.tar.gz"
sha256="c129cc9429b37ef08ff162078d9feb0500070f4f5df4f4de9a456a1c262c6866"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
