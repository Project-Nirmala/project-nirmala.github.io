pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="2938a80be1a74d060eb2ee7102432aafa2a873b90d1b64057c0c3b012d6d60ad"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
