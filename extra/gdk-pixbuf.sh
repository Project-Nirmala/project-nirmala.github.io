pkgname=gdk-pixbuf
pkgver=2.42.12
pkgrel=1
pkgdesc="Image loading library with built-in PNG loader (static)"
depends="devel glib libpng"
source="https://download.gnome.org/sources/gdk-pixbuf/2.42/gdk-pixbuf-2.42.12.tar.xz"
sha256="b9505b3445b9a7e48ced34760c3bcb73e966df3ac94c95a148cb669ab748e3c7"

build() {
    cd "$srcdir/gdk-pixbuf-2.42.12"

    meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dtests=false \
        -Dinstalled_tests=false \
        -Dintrospection=disabled \
        -Dgtk_doc=false \
        -Dman=false \
        -Dc_link_args="-lpng -lz" \
        -Dgio_sniffing=false \
        -Dpng=enabled \
        -Djpeg=disabled \
        -Dtiff=disabled \
        -Dgif=disabled \
        -Dothers=disabled \
        -Dbuiltin_loaders=png

    meson compile -C build
}

package() {
    cd "$srcdir/gdk-pixbuf-2.42.12"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
