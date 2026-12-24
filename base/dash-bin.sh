pkgname=dash-bin
pkgver=0.9
pkgrel=47
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r47.tar.gz"
sha256="37b868bb6ca3236dca9b261fb2b42668ae852c6534d6179f0f4396f6dfb484b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
