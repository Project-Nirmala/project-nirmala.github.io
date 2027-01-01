pkgname=awk-bin
pkgver=0.1
pkgrel=72
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r72.tar.gz"
sha256="002cac3b08d28c934275065cb71b8af084a83f7942b46a564abf64d6ff170e4f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
