pkgname=devel
pkgver=0.9
pkgrel=33
pkgdesc="Everything needed to build ports"
depends="nircc-toolchain sbase-bin bsdtools-bin awk-bin"
source=""
sha256=""

package() {
    mkdir -p "$pkgdir/usr/share/nirpkg/meta"
    echo "$pkgname $pkgver" > "$pkgdir/usr/share/nirpkg/meta/$pkgname"
}
