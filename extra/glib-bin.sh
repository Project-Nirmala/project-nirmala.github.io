pkgname=glib-bin
handle=glib
pkgver=2.84.0
pkgrel=1
pkgdesc="Core GLib, GObject, GIO and GModule libraries (static) (prebuilt)"
depends="libffi pcre2 zlib libiconv libintl"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-glib-2.84.0-1/glib-2.84.0-1-x86_64.tar.gz"
sha256="fec2569eb2eefddbd1b31cc6abd1d574ea3524bc4cd852331010f014ab5dc5fe"

build() {
    :
}

package() {
    cp -R "$srcdir/glib-2.84.0-1/." "$pkgdir/"
}
