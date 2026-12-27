pkgname=gzip-bin
pkgver=0.9
pkgrel=56
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r56.tar.gz"
sha256="9433b64ba19e6433d8dd89e3fa8215f124a99b6ea72eb5e9678027b60fc877a9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
