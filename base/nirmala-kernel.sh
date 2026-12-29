pkgname=nirmala-kernel
pkgver=0.1
pkgrel=63
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r63.tar.gz"
sha256="d7442420b03e6ac16714eb09c452c69eda3bccf6f99b2dcb400400f3d169ca3c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
