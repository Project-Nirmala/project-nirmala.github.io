pkgname=awk-bin
pkgver=0.9
pkgrel=49
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r49.tar.gz"
sha256="90f559f0bd494e0eb4bbfed431ad0d044f37adbb563baa7b8e08d5908c457310"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
