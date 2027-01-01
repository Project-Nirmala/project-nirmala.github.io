pkgname=atk
pkgver=2.38.0
pkgrel=1
pkgdesc="Accessibility toolkit library (static)"
depends="devel glib"
source="https://download.gnome.org/sources/atk/2.38/atk-2.38.0.tar.xz"
sha256="ac4de2a4ef4bd5665052952fe169657e65e895c5057dffb3c2a810f6191a0c36"

build() {
    cd "$srcdir/atk-2.38.0"

    meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dintrospection=false

    meson compile -C build
}

package() {
    cd "$srcdir/atk-2.38.0"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
