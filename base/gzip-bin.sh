pkgname=gzip-bin
pkgver=0.9
pkgrel=35
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r35.tar.gz"
sha256="e3bd906951b2325a3120976768a97d26d5d32df70c45a78783c5faead24681d5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
