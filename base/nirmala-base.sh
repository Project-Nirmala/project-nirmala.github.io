pkgname=nirmala-base
pkgver=0.9
pkgrel=34
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r34.tar.gz"
sha256="781b09e26b900edb3ffacccb4ecc68bb2fafa59fcb21658da7590c1cd042a5e5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
