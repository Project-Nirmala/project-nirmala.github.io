pkgname=eve-settings-bin
handle=eve-settings
pkgver=2.4
pkgrel=1
pkgdesc="Eve appearance settings (prebuilt)"
depends="pkgconf gtk3"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-eve-settings-2.4-1/eve-settings-2.4-1-x86_64.tar.gz"
sha256="328a375c120a203978a836e18d823de64ca0f26fd7fbd8b7bd0f435ad0c7db5e"

build() {
    :
}

package() {
    cp -R "$srcdir/eve-settings-2.4-1/." "$pkgdir/"
}
