pkgname=bsdtools-bin
pkgver=0.9
pkgrel=44
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r44.tar.gz"
sha256="7c74a4078f6cd1d87504d62d425ba709ee3bcd55e09eca3d50252582bf8a2ee5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
