pkgname=bsdtools-bin
pkgver=0.9
pkgrel=34
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r34.tar.gz"
sha256="0b5e4096caaad74fd27c6b80d214efa8ec22b34a033258dbab24f984c3fa53c6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
