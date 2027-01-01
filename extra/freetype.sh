pkgname=freetype
pkgver=2.13.3
pkgrel=1
pkgdesc="Font rasterization library (static)"
depends="devel zlib"
source="https://downloads.sourceforge.net/freetype/freetype-2.13.3.tar.xz"
sha256="0550350666d427c74daeb85d5ac7bb353acba5f76956395995311a9c6f063289"



build() {

    cd "$srcdir/freetype-2.13.3"

    meson setup build --prefix=/usr --libdir=lib --default-library=static --wrap-mode=nofallback -Dbrotli=disabled -Dbzip2=disabled -Dharfbuzz=disabled -Dpng=disabled -Dzlib=system -Dtests=disabled

    meson compile -C build

}



package() {

    cd "$srcdir/freetype-2.13.3"

    DESTDIR="$pkgdir" meson install -C build --no-rebuild

}

