pkgname=oksh-bin
pkgver=0.9
pkgrel=44
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r44.tar.gz"
sha256="36d387de0356abd664c0ad0fee86a1bced2668b8585950e38bdcde9c84c71d19"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
