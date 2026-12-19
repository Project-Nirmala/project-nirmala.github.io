pkgname=nirmala-base
pkgver=0.9
pkgrel=35
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r35.tar.gz"
sha256="e56a1eea6abd09e431fca5eb1fb7a2cb27178199f2f88f6676da314fe131cc57"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
