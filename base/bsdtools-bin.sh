pkgname=bsdtools-bin
pkgver=0.1
pkgrel=62
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r62.tar.gz"
sha256="f69b59630b65ca3cd4f70c4d0bef3ddc8230a6e81596775351cce6a667f5aca3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
