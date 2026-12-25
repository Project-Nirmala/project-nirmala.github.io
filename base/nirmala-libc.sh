pkgname=nirmala-libc
pkgver=0.9
pkgrel=49
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r49.tar.gz"
sha256="2ff4b4a83005acb0844689ccc2fe3497201c2c36091b9d53897b90650b2f7a91"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
