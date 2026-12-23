pkgname=oksh-bin
pkgver=0.9
pkgrel=43
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r43.tar.gz"
sha256="f0751195370515069bec84a3e9c68413e945626acd7ac138b3d8c4c9aa2be718"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
