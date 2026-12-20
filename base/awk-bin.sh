pkgname=awk-bin
pkgver=0.9
pkgrel=35
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r35.tar.gz"
sha256="5af0319bf5a88db47781f3dc3aff912bdf4a0f5dac00ee6bcb3e9a3051f76651"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
