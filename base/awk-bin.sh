pkgname=awk-bin
pkgver=0.1
pkgrel=73
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r73.tar.gz"
sha256="6e8f77f9b0a734568e117c5d11a1470cc4c496526cbc34de42e8e542caa99199"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
