pkgname=bsdtools-bin
pkgver=0.1
pkgrel=72
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r72.tar.gz"
sha256="4a6a0c83f227be3efc4a46f1183e99474eaa6a6476a45a7dc536411cf02995f3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
