pkgname=ttf-dejavu-bin
handle=ttf-dejavu
pkgver=2.37
pkgrel=2
pkgdesc="DejaVu Sans and Sans Mono fonts (prebuilt)"
depends="bzip2"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-ttf-dejavu-2.37-2/ttf-dejavu-2.37-2-x86_64.tar.gz"
sha256="576f34b980fbeb1d2eff2f75149607a115f9bb29c7181cda687933c87e5f82b2"

build() {
    :
}

package() {
    cp -R "$srcdir/ttf-dejavu-2.37-2/." "$pkgdir/"
}
