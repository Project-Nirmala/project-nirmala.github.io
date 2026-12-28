pkgname=oksh-bin
pkgver=0.1
pkgrel=62
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r62.tar.gz"
sha256="d953bbbd3588e99feb8003f974930c1d4c7a754a577f65601edbf4f2ef1c76fb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
