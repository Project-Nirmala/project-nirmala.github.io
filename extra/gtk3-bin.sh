pkgname=gtk3-bin
handle=gtk3
pkgver=3.24.49
pkgrel=1
pkgdesc="GTK 3 toolkit with the Papaya display backend (static) (prebuilt)"
depends="atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gtk3-3.24.49-1/gtk3-3.24.49-1-x86_64.tar.gz"
sha256="232088b5ead73414ce71ac403a59349b6965efd9fc39c8cd6d7af4507f00d307"

build() {
    :
}

package() {
    cp -R "$srcdir/gtk3-3.24.49-1/." "$pkgdir/"
}
