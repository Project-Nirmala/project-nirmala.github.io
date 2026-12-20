pkgname=bsdtools-bin
pkgver=0.9
pkgrel=36
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r36.tar.gz"
sha256="124008d961e21ec4214ceb9a46404f25d9f7d89036913adb20815ddb64acc191"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
