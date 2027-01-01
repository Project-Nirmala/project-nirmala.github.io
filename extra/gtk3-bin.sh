pkgname=gtk3-bin
handle=gtk3
pkgver=3.24.49
pkgrel=3
pkgdesc="GTK 3 toolkit with the Papaya display backend (static) (prebuilt)"
depends="atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gtk3-3.24.49-3/gtk3-3.24.49-3-x86_64.tar.gz"
sha256="6dad93377151ec39cd6334184b19b39861f34ae9849adbd911ed40cba7e5f607"

build() {
    :
}

package() {
    cp -R "$srcdir/gtk3-3.24.49-3/." "$pkgdir/"
}
