pkgname=gtk3
pkgver=3.24.49
pkgrel=5
pkgdesc="GTK 3 toolkit with the Papaya display backend (static)"
depends="devel atk cairo libepoxy fontconfig freetype fribidi gdk-pixbuf glib harfbuzz pixman pango ttf-dejavu"
source="https://download.gnome.org/sources/gtk/3.24/gtk-3.24.49.tar.xz dist/gtk3-patches-2.tar.gz"
sha256="5ea52c6a28f0e5ecf2e9a3c2facbb30d040b73871fcd5f33cd1317e9018a146e cbf7c61b9c39f97a6ef5cb10e58262dc7da699147b0f5e8d4a611f8d576d4228"

build() {
    cd "$srcdir/gtk-3.24.49"

    python3 "$srcdir/gtk3-patches/apply.py" "$PWD"

    if [ -n "${sysroot:-}" ]; then
        mkdir -p "$sysroot/usr/include/papaya" "$sysroot/usr/lib"
        cp "$top/lib/libpapaya/include/papaya/papaya.h" \
            "$sysroot/usr/include/papaya/papaya.h"
        mkdir -p "$srcdir/papaya"
        for f in "$top"/lib/libpapaya/src/*.c; do
            [ "${f##*/}" != screen.c ] || continue
            cc -O2 -I "$top/lib/libpapaya/include" -c "$f" \
                -o "$srcdir/papaya/$(basename "$f" .c).o"
        done
        rm -f "$sysroot/usr/lib/libpapaya.a"
        ar rcs "$sysroot/usr/lib/libpapaya.a" "$srcdir/papaya"/*.o
    fi

    sed "s/^if print_backends.contains('file')\$/if false/" modules/printbackends/meson.build > printbackends.tmp
    cat printbackends.tmp > modules/printbackends/meson.build

    meson setup build \
        --prefix=/usr \
        --libdir=lib \
        --default-library=static \
        --wrap-mode=nofallback \
        -Dpapaya_backend=true \
        -Dbuiltin_immodules=all \
        -Dbuiltin_immodules=all \
        -Dx11_backend=false \
        -Dwayland_backend=false \
        -Dbroadway_backend=false \
        -Dwin32_backend=false \
        -Dquartz_backend=false \
        -Dintrospection=false \
        -Dgtk_doc=false \
        -Dman=false \
        -Dtests=false \
        -Dinstalled_tests=false \
        -Ddemos=false \
        -Dexamples=false \
        -Dprint_backends=file \
        -Dxinerama=no

    meson compile -C build
}

package() {
    cd "$srcdir/gtk-3.24.49"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild
}
