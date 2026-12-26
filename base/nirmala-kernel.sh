pkgname=nirmala-kernel
pkgver=0.9
pkgrel=49
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r49.tar.gz"
sha256="7a40ddc89386a2328d946ca1712a1ed9108181eac18d28ee89622d91410bdc8b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
