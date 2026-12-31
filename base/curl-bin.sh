pkgname=curl-bin
pkgver=0.1
pkgrel=71
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r71.tar.gz"
sha256="e3d378c5796a94b4ea0e9fba33320afb3899494ead7358e51d7e18f5ffd37589"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
