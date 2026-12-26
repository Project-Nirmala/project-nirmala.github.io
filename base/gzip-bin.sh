pkgname=gzip-bin
pkgver=0.9
pkgrel=51
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r51.tar.gz"
sha256="c6177327771161225034cbdff2e1e333c26aea76c1b3c1663a7da1f0361bc8d2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
