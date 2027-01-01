pkgname=glib
pkgver=2.84.0
pkgrel=1
pkgdesc="Core GLib, GObject, GIO and GModule libraries (static)"
depends="devel libffi pcre2 zlib libiconv libintl"
source="https://download.gnome.org/sources/glib/2.84/glib-2.84.0.tar.xz dist/glib-patches-1.tar.gz"
sha256="f8823600cb85425e2815cfad82ea20fdaa538482ab74e7293d58b3f64a5aff6a 50aa9499f16f915753995ce2b0995bfcb4646462324235ca0461a89486d34c6d"

build() {
    cd "$srcdir/glib-2.84.0"

    python3 "$srcdir/glib-patches/apply.py" "$PWD"

    meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dtests=false \
        -Dinstalled_tests=false \
        -Dintrospection=disabled \
        -Dgtk_doc=false \
        -Dman-pages=false \
        -Dlibmount=disabled \
        -Dxattr=false

    meson compile -C build
}

package() {
    cd "$srcdir/glib-2.84.0"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
