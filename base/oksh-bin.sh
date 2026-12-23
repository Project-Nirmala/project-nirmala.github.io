pkgname=oksh-bin
pkgver=0.9
pkgrel=43
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r43.tar.gz"
sha256="ac13211aff6134f09475c3dbe635ddf1abb5708309b7df34a16f2925e0496806"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
