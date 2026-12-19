pkgname=bsdtools-bin
pkgver=0.9
pkgrel=34
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r34.tar.gz"
sha256="66df77f9e68b3a9cb33defc2764552a9d74a5c2fd89d6ddc89a7638ffe338e2b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
