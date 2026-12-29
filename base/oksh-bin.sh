pkgname=oksh-bin
pkgver=0.1
pkgrel=63
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r63.tar.gz"
sha256="41de7e8cd3fad47c3beedbdfd58424866d8066abc05229127e624a3f8c62d33a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
