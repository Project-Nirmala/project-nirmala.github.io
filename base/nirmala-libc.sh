pkgname=nirmala-libc
pkgver=0.9
pkgrel=33
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r33.tar.gz"
sha256="22a4b8bcfc80ffa371dd0d39b2b37b9d4ce9173198cbc1feda32eff368fec14c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
