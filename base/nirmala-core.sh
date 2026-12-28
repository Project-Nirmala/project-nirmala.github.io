pkgname=nirmala-core
pkgver=0.9
pkgrel=61
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r61.tar.gz"
sha256="423760a5b409fb0c8038b51bb0ae5b64e0fbdbdd985a3d48c9bfbf88f9f6dffd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
