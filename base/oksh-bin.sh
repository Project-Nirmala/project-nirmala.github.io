pkgname=oksh-bin
pkgver=0.1
pkgrel=69
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r69.tar.gz"
sha256="3e03beae779ea758b6deea38687a6cf166543a1682df2df5015bcef892461a84"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
