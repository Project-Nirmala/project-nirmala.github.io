pkgname=oksh-bin
pkgver=0.1
pkgrel=62
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r62.tar.gz"
sha256="23a4897c15953eecee92f49531d1e2269f2a3d4775cfcf53a40a832710bdd1c9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
