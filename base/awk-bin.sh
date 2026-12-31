pkgname=awk-bin
pkgver=0.1
pkgrel=66
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r66.tar.gz"
sha256="cdc692ccc0e14ad1ec43120c4a943ba41c6fa9f3a4725442f1ad4e9ddfe7e8b2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
