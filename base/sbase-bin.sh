pkgname=sbase-bin
pkgver=0.9
pkgrel=34
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r34.tar.gz"
sha256="1bdb2dd42392e7ef0b7c4fd941d77672ba1e81d81e5976bf45504c2ca5955f5c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
