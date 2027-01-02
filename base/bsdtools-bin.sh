pkgname=bsdtools-bin
pkgver=0.1
pkgrel=73
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r73.tar.gz"
sha256="d528538c11056bfe7e03b697b841d2082c72fb15b96161c650b4a5db9a5374ca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
