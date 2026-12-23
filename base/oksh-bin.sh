pkgname=oksh-bin
pkgver=0.9
pkgrel=43
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r43.tar.gz"
sha256="b483c8e43adf12c78cb997fb620b82b6f78101d5022e841a2edcda01c3fc34bf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
