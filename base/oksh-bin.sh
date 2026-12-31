pkgname=oksh-bin
pkgver=0.1
pkgrel=71
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r71.tar.gz"
sha256="d344ce3cc7958c08f22a2a9557e502d7f6a0cc74e332ba80d8b0311a3b75f8e6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
