pkgname=awk-bin
pkgver=0.1
pkgrel=62
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r62.tar.gz"
sha256="c9e2a5c10ab9c03b04f4157f3ccf9d92bd7c313e92aca4489a7bd241c8fcbc8f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
