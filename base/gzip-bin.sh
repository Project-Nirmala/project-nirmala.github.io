pkgname=gzip-bin
pkgver=0.9
pkgrel=49
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r49.tar.gz"
sha256="bdf6fb59214f5c45886d642a34fa038116a6ac04b235200021f07e0e3a4bda4c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
