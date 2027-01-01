pkgname=awk-bin
pkgver=0.1
pkgrel=72
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r72.tar.gz"
sha256="2ee6ecc2a9c80f4806d9055979e99c2710af29d6b73f36b3d168ffecbf4bf105"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
