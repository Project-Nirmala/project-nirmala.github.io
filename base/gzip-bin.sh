pkgname=gzip-bin
pkgver=0.1
pkgrel=72
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r72.tar.gz"
sha256="5a366cda72bc30dc52d6b684573d2cea04af1e2b9bd13581b8ce913e14773448"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
