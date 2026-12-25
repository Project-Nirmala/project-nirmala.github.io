pkgname=oksh-bin
pkgver=0.9
pkgrel=49
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r49.tar.gz"
sha256="8970d599c1be08a7d0c9edaecab84f1f1e0191a112a5df5cef954b89bcbc575a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
