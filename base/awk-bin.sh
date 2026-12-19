pkgname=awk-bin
pkgver=0.9
pkgrel=34
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r34.tar.gz"
sha256="d5087ccc89611f7e2dfbcb99d7fb067955275f1b368b7e51d429b91cefd4a253"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
