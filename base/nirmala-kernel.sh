pkgname=nirmala-kernel
pkgver=0.9
pkgrel=33
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r33.tar.gz"
sha256="21b3db159b83d5b536c533c0a08b3e797b57df2c76b8363b9d92a4986c0e9b4b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
