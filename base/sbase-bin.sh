pkgname=sbase-bin
pkgver=0.9
pkgrel=44
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r44.tar.gz"
sha256="71628e6e0a8f0c1c257363a007ff17788fec332906c72a1ff6d1b592e30558b0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
