pkgname=awk-bin
pkgver=0.9
pkgrel=43
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r43.tar.gz"
sha256="349a0fe440a744573a1b7d614db7b7a67753c7654fbb73ab6e96a66f1d128f77"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
