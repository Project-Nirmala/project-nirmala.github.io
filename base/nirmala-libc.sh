pkgname=nirmala-libc
pkgver=0.9
pkgrel=51
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r51.tar.gz"
sha256="2b04dd9ead81a634e5056e906f97209b1860a6eb0938b188d24720d6e6bf8db1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
