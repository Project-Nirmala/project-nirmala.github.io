pkgname=nirmala-kernel
pkgver=0.9
pkgrel=34
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r34.tar.gz"
sha256="7b2a0d7b64a28b7e3a12284f445540f9b4599144ef91cf9a9204d49ef70e280f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
