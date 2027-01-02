pkgname=oksh-bin
pkgver=0.1
pkgrel=73
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r73.tar.gz"
sha256="1b863a2b88d7b20dfa4def082d802a46e628d03b548153bc4c78aa8781e58032"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
