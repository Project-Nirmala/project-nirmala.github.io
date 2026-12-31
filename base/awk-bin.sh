pkgname=awk-bin
pkgver=0.1
pkgrel=70
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r70.tar.gz"
sha256="1f4f2227469234037587f63cf2e78eae10d8445f05c3b057597507db53564c63"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
