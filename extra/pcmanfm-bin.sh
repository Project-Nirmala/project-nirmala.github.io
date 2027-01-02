pkgname=pcmanfm-bin
handle=pcmanfm
pkgver=1.3.2
pkgrel=1
pkgdesc="PCManFM file manager with libfm and menu-cache (static) (prebuilt)"
depends="pkgconf gtk3 eve-data"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-pcmanfm-1.3.2-1/pcmanfm-1.3.2-1-x86_64.tar.gz"
sha256="2c5a90d3eae3a89d2bf052cc898a42647af0eae632659cf2775a02dbbc798d76"

build() {
    :
}

package() {
    cp -R "$srcdir/pcmanfm-1.3.2-1/." "$pkgdir/"
}
