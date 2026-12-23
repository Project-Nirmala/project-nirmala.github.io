pkgname=bsdtools-bin
pkgver=0.9
pkgrel=43
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r43.tar.gz"
sha256="260c59a29048822d8dc1954e6d466221cbaf567563df035e9287e3074033127d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
