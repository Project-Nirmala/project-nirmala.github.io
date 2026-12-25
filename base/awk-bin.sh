pkgname=awk-bin
pkgver=0.9
pkgrel=47
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r47.tar.gz"
sha256="b4fa5561f6f23b0652553fea34b9cd2c9894a109f5971f7e137c67767879a1a7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
