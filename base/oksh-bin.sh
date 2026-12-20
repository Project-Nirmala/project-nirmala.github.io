pkgname=oksh-bin
pkgver=0.9
pkgrel=36
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r36.tar.gz"
sha256="b918339678aafd2c72e334e1ce5cebc0ba7541d65d52179197b3321779f3b8c4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
