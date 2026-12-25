pkgname=nirmala-libc
pkgver=0.9
pkgrel=47
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r47.tar.gz"
sha256="bb7a91ebc098fa50862b1204c5920de34bb4a1c6e71f4b40fb176aa668f1b5bc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
