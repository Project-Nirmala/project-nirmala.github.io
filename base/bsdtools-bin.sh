pkgname=bsdtools-bin
pkgver=0.1
pkgrel=62
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r62.tar.gz"
sha256="2161762a1642697a4005899aef12b7121b096884dfc6d9752052d1bf9131cb82"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
