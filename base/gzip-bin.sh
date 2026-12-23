pkgname=gzip-bin
pkgver=0.9
pkgrel=44
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r44.tar.gz"
sha256="1bee66af174fbf7653ec31a59e84b3af8e8c59a3fb34e075e758a9d33eb7f31c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
