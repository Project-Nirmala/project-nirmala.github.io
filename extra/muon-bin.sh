pkgname=muon-bin
handle=muon
pkgver=0.7.0
pkgrel=1
pkgdesc="C99 Meson-compatible build system (bootstrap executable) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-muon-0.7.0-1/muon-0.7.0-1-x86_64.tar.gz"
sha256="4fd20777ec9b71f3fd809fe4a5134dd9e77d0c52f7b291220ed70b138b312474"

build() {
    :
}

package() {
    cp -R "$srcdir/muon-0.7.0-1/." "$pkgdir/"
}
