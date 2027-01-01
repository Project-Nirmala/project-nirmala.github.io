pkgname=awk-bin
pkgver=0.1
pkgrel=72
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r72.tar.gz"
sha256="9da517652ddd6d5faed7dd9169fda75a72e1e26c67af66f1e504985b2071747a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
