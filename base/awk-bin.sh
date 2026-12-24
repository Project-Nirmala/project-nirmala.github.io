pkgname=awk-bin
pkgver=0.9
pkgrel=1
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r1.tar.gz"
sha256="5d3841e54f57bfde17f37ab6a4ba5d7f02db826f4b2fc9f9371729ed9e3079a9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
