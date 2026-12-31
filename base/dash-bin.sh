pkgname=dash-bin
pkgver=0.1
pkgrel=67
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r67.tar.gz"
sha256="b53d7c5874ef7a2306064de89795ac35d36f6e93294f3dfd5091fa8fd6514940"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
