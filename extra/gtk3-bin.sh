pkgname=gtk3-bin
handle=gtk3
pkgver=3.24.49
pkgrel=5
pkgdesc="GTK 3 toolkit with the Papaya display backend (static) (prebuilt)"
depends="atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gtk3-3.24.49-5/gtk3-3.24.49-5-x86_64.tar.gz"
sha256="79edb28bcb32c4ca5406b1e56bd0f2e38e473e95288f136d1888f53fae3de25c"

build() {
    :
}

package() {
    cp -R "$srcdir/gtk3-3.24.49-5/." "$pkgdir/"
}
