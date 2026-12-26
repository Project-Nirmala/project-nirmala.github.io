pkgname=gzip-bin
pkgver=0.9
pkgrel=49
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r49.tar.gz"
sha256="3eba2472395500f0d5de56180d42e818c7e256118541fae417ab5ec6dcfc14ca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
