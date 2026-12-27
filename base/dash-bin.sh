pkgname=dash-bin
pkgver=0.9
pkgrel=56
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r56.tar.gz"
sha256="f873eadbdce25fbac6899987a4d847f3ef6d92a52ea8edb917af6d81e9b7f887"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
