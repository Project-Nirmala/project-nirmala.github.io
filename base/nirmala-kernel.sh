pkgname=nirmala-kernel
pkgver=0.1
pkgrel=72
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r72.tar.gz"
sha256="a71c2c0bc94ba956ff39c24c045f1b452bb597a888794cbdbb116fd868a87a71"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
