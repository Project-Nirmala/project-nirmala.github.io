pkgname=nirmala-kernel
pkgver=0.1
pkgrel=73
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r73.tar.gz"
sha256="abf84b0bae4d1500b2d5867b39e38631656909c4110df2fad94182a3ec4637b9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
