pkgname=oksh-bin
pkgver=0.1
pkgrel=72
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r72.tar.gz"
sha256="efb55f983ad02e9c49aae97f75d32a7506faa129d5905d6c7b0efbb3120f1cb2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
