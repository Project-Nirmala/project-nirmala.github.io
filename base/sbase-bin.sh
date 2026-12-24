pkgname=sbase-bin
pkgver=0.9
pkgrel=1
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r1.tar.gz"
sha256="20e97379d6b9020938ce8490f79b792daf9319b0f50810c967146f7289e05996"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
