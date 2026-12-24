pkgname=awk-bin
pkgver=0.9
pkgrel=47
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r47.tar.gz"
sha256="ddb2809378c777d4c6485e94bb2ca364a28b3d76aba0d23ed632b05c2cc84542"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
