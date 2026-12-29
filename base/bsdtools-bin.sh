pkgname=bsdtools-bin
pkgver=0.1
pkgrel=62
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r62.tar.gz"
sha256="a2cb6b8bb34c294dd65de5cc79cc7057e48ac8df96aa2729a86495be69d1e1fb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
