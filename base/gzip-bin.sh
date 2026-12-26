pkgname=gzip-bin
pkgver=0.9
pkgrel=51
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r51.tar.gz"
sha256="c3e989a4fb45b3772e1c3ee90626557de73a99bb676ffe2fc5b8bcbf3ad70618"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
