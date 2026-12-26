pkgname=oksh-bin
pkgver=0.9
pkgrel=51
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r51.tar.gz"
sha256="a7fe1fa0e399d5e2274c9bd85f54181a18098a81d05acb123fef4f9967ff32f4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
