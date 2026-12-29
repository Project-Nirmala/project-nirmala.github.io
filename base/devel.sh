pkgname=devel
pkgver=0.1
pkgrel=63
pkgdesc="Everything needed to build ports"
depends="nircc-toolchain bsdtools-bin awk-bin"
source=""
sha256=""

package() {
    mkdir -p "$pkgdir/usr/share/nirpkg/meta"
    echo "$pkgname $pkgver" > "$pkgdir/usr/share/nirpkg/meta/$pkgname"
}
