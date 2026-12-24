pkgname=nirmala-kernel
pkgver=0.9
pkgrel=47
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r47.tar.gz"
sha256="51c4a72944d4bd3ab4998682fad0500982e4de5ecb152f3c57ef2bc63fcd28ae"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
