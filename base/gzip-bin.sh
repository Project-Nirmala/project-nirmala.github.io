pkgname=gzip-bin
pkgver=0.1
pkgrel=71
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r71.tar.gz"
sha256="e55bc34af79566d9ffe8e3347d3e1d3a3f98732194bbeff5b8a65f007f36e3d3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
