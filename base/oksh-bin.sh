pkgname=oksh-bin
pkgver=0.1
pkgrel=67
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r67.tar.gz"
sha256="29e46835c68a8f7ecc43dc60fc29215c283b8113e69279eb29b6e218aa8af010"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
