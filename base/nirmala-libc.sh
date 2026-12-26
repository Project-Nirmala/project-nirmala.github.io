pkgname=nirmala-libc
pkgver=0.9
pkgrel=49
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r49.tar.gz"
sha256="44cbac75d11bb402eb8bd4bf41234d1bc1668f0d4f84539c84155dc8dbc431a9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
