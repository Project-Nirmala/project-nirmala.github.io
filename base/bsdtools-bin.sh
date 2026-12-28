pkgname=bsdtools-bin
pkgver=0.1
pkgrel=62
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r62.tar.gz"
sha256="23302eaaf34b085555ea191f4763a4ded2c9d5c7ff81c6f692075d007d695b70"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
