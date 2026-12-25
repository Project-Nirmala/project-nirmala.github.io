pkgname=oksh-bin
pkgver=0.9
pkgrel=47
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r47.tar.gz"
sha256="61dc847e8dac93b6b53fa866a3e5afae683e1636679627ec9e384423728ac358"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
