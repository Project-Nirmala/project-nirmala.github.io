pkgname=gzip-bin
pkgver=0.1
pkgrel=69
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r69.tar.gz"
sha256="7a5eb2c4e8c82bfe7c1a513a17b83723b91b43d015df52d118bcdb9a66113762"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
