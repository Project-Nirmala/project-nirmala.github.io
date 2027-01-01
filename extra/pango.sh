pkgname=pango
pkgver=1.50.14
pkgrel=2
pkgdesc="International text layout and rendering library (static)"
depends="devel glib cairo freetype fontconfig fribidi harfbuzz"
source="https://download.gnome.org/sources/pango/1.50/pango-1.50.14.tar.xz"
sha256="1d67f205bfc318c27a29cfdfb6828568df566795df0cb51d2189cde7f2d581e8"

build() {
    cd "$srcdir/pango-1.50.14"

    printf "[binaries]\ncpp = 'g++'\n" > cpp.ini
    meson setup build --cross-file cpp.ini \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dintrospection=disabled \
        -Dgtk_doc=false \
        -Dxft=disabled

    meson compile -C build
}

package() {
    cd "$srcdir/pango-1.50.14"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
