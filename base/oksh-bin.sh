pkgname=oksh-bin
pkgver=0.9
pkgrel=49
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r49.tar.gz"
sha256="7c50b76c78e68f015e52f14903c6d09a6550022ef6c904b925d5dd92e85a2e2b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
