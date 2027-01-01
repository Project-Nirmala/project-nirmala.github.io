pkgname=cairo-bin
handle=cairo
pkgver=1.16.0
pkgrel=1
pkgdesc="2D graphics library with image surfaces (static) (prebuilt)"
depends="pixman glib freetype fontconfig libpng zlib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-cairo-1.16.0-1/cairo-1.16.0-1-x86_64.tar.gz"
sha256="de15426372e3b46e7676b2809ee7ac5fc08eddae50761308857c8c0ce24a123c"

build() {
    :
}

package() {
    cp -R "$srcdir/cairo-1.16.0-1/." "$pkgdir/"
}
