pkgname=eve-panel-bin
handle=eve-panel
pkgver=2.4
pkgrel=1
pkgdesc="Eve panels, application menu and session script (prebuilt)"
depends="evewm eve-settings"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-eve-panel-2.4-1/eve-panel-2.4-1-x86_64.tar.gz"
sha256="2d55ee673804953bfd8896a6b6ba6a4f05b2bd29f34d0cbcc0b42ce4c3d4b466"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-panel-2.4-1/." "$pkgdir/"
}
