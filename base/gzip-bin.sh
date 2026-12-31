pkgname=gzip-bin
pkgver=0.1
pkgrel=67
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r67.tar.gz"
sha256="c6215e58625a95a6ab4fde7ebadbff8a43af3c8a2f8e0a99510dd4249dbe1445"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
