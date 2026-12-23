pkgname=awk-bin
pkgver=0.9
pkgrel=44
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r44.tar.gz"
sha256="0651a9249edcfdb50283c2a0eeac023ce72728a6116d15ed18193b555d6925d8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
