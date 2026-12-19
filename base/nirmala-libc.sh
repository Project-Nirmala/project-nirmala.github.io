pkgname=nirmala-libc
pkgver=0.9
pkgrel=34
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r34.tar.gz"
sha256="a5f65fbbbc2055c42024942e10b09a166d7179e5f94446a575a91968100a489c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
