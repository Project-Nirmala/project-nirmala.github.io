pkgname=bsdtools-bin
pkgver=0.9
pkgrel=49
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r49.tar.gz"
sha256="fbeec0634798210593db43076e417eb63dc512b1fe5032221aebbb1571aa4f3c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
