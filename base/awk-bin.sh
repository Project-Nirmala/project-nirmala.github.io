pkgname=awk-bin
pkgver=0.9
pkgrel=47
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r47.tar.gz"
sha256="3a4fc211d8095b6f2d31b16ba1530fdc289c11254ede45461132600325a71e6b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
