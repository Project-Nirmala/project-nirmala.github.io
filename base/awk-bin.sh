pkgname=awk-bin
pkgver=0.9
pkgrel=56
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r56.tar.gz"
sha256="d55f8d0adf1e5e749af187dcf261febed1fea8c1077181ff9d269031cd8228ea"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
