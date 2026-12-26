pkgname=oksh-bin
pkgver=0.9
pkgrel=49
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r49.tar.gz"
sha256="80be28130281859b99f1c080d601ee7a7d92e6e159f5a08445c41d9b3af8dd06"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
