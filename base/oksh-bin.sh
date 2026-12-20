pkgname=oksh-bin
pkgver=0.9
pkgrel=36
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r36.tar.gz"
sha256="0465e48e9e59fb64b146780353bb9eb6e966e1d4cfd255d233a58a7e6b305360"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
