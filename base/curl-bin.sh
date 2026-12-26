pkgname=curl-bin
pkgver=0.9
pkgrel=51
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r51.tar.gz"
sha256="02d1045a78f9a6430480df721f01c7b2bb00099da8373b3f175b2e4aaddbd561"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
