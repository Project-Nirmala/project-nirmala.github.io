pkgname=oksh-bin
pkgver=0.9
pkgrel=56
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r56.tar.gz"
sha256="62edf6396fa4fc9f08259350511e3af5ac670e58bc9ec421f5e56abe03067679"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
