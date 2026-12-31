pkgname=dash-bin
pkgver=0.1
pkgrel=66
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r66.tar.gz"
sha256="8001e17e22f7c035f662c6e9381f10160c181a2843d3352d013a41a243dfdb6e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
