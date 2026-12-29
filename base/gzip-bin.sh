pkgname=gzip-bin
pkgver=0.1
pkgrel=62
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r62.tar.gz"
sha256="a7b4ddb8626f171dc7ad1ec02936081458efae9d4cac6e4c55244cd9c956f752"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
