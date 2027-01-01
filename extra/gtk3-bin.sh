pkgname=gtk3-bin
handle=gtk3
pkgver=3.24.49
pkgrel=7
pkgdesc="GTK 3 toolkit with the Papaya display backend (static) (prebuilt)"
depends="atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango ttf-dejavu"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-gtk3-3.24.49-7/gtk3-3.24.49-7-x86_64.tar.gz"
sha256="356a13aa3512c81f1ca30206f8bb0687cfa5374ba7b5bf5073ac28018408c36d"

build() {
    :
}

package() {
    cp -R "$srcdir/gtk3-3.24.49-7/." "$pkgdir/"
}
