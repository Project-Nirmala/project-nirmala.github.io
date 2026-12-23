pkgname=awk-bin
pkgver=0.9
pkgrel=43
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r43.tar.gz"
sha256="3d85e10c5c324ecab9c2c7b6aab1f97e30631242037e4d4e143428f3da730082"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
