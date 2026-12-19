pkgname=sbase-bin
pkgver=0.9
pkgrel=35
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r35.tar.gz"
sha256="28ddf50bff410d094ba29036e55ad324fccbd43a30ec4ca3d578c866b146a3f4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
