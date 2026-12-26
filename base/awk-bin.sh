pkgname=awk-bin
pkgver=0.9
pkgrel=49
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r49.tar.gz"
sha256="91ff8a945f2ff75da63d02f88ee021779a6caf5db49b90f54210981da62fcea4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
