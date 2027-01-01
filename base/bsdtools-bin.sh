pkgname=bsdtools-bin
pkgver=0.1
pkgrel=72
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r72.tar.gz"
sha256="431772f0ab594e08e1c2fc80fe730a92cc1f4ea7ebbdc644381c310a85d2cbca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
