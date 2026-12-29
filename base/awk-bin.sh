pkgname=awk-bin
pkgver=0.1
pkgrel=64
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r64.tar.gz"
sha256="870db77e970fbfe9260bf49f5c601e014d6f95093e4e46c3b3f9b96e3f57618f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
