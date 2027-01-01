pkgname=gtk3-bin
handle=gtk3
pkgver=3.24.49
pkgrel=6
pkgdesc="GTK 3 toolkit with the Papaya display backend (static) (prebuilt)"
depends="atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gtk3-3.24.49-6/gtk3-3.24.49-6-x86_64.tar.gz"
sha256="115966c097250db54b512526f8510e3f19be1f70b13e8477f5a2c58d9b4a4568"

build() {
    :
}

package() {
    cp -R "$srcdir/gtk3-3.24.49-6/." "$pkgdir/"
}
