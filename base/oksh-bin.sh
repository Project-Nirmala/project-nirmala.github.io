pkgname=oksh-bin
pkgver=0.1
pkgrel=62
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r62.tar.gz"
sha256="b90f166ee681608be626c8bff1ad307332031a74e700abb2b875ab817dd42bd7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
