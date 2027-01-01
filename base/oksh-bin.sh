pkgname=oksh-bin
pkgver=0.1
pkgrel=72
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r72.tar.gz"
sha256="c59c0be6f9f2a758a117dcf45482b8b7bc020f0f9897faf9f51c06408d18b35d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
