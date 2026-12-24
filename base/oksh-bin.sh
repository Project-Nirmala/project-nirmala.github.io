pkgname=oksh-bin
pkgver=0.9
pkgrel=47
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r47.tar.gz"
sha256="22470f6083d7297a033c1bd5a8c599905d89d7e4537824d13965cef95745c025"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
