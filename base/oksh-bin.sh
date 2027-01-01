pkgname=oksh-bin
pkgver=0.1
pkgrel=72
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r72.tar.gz"
sha256="24268edf7a8be90eb17a4785e6b1016c69e41cd1d8f1ca7da7ed54cb4d08570a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
