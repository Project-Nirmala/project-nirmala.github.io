pkgname=dash-bin
pkgver=0.9
pkgrel=51
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r51.tar.gz"
sha256="8a9b3655441b34500318d5dc6158adeddaa697f0b1a45f719c74352b0147ee76"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
