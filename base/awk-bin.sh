pkgname=awk-bin
pkgver=0.9
pkgrel=49
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r49.tar.gz"
sha256="68defd30fc0df997222e3fb88b2cd493e1bdcebd7e6f58aedda518843e484a14"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
