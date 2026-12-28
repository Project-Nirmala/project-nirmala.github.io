pkgname=bsdtools-bin
pkgver=0.9
pkgrel=61
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r61.tar.gz"
sha256="86ff60a36331fca11eb884633aa1c0a0d328260aaa5a9a337637b3b922124414"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
