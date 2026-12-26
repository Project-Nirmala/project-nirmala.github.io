pkgname=awk-bin
pkgver=0.9
pkgrel=49
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r49.tar.gz"
sha256="c141fe5418401f00d68a053a5bd64b3b26a14bb68f0b1c7665a05024ff9e46a9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
