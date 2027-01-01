pkgname=bsdtools-bin
pkgver=0.1
pkgrel=72
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r72.tar.gz"
sha256="3e8caec3ae7c32f75775403b802678cbfbd91aad2256c418655f2ad98caf5658"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
