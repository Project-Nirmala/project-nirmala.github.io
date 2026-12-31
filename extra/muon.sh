pkgname=muon
pkgver=0.7.0
pkgrel=1
pkgdesc="C99 Meson-compatible build system (bootstrap executable)"
depends="devel"
source="https://github.com/muon-build/muon/archive/refs/tags/0.7.0.tar.gz dist/muon-patches-1.tar.gz"
sha256="e7095741dc11338f5ed8e0aa02e993fc34df4295dad4296127bbb212bcf56e07 633f11e3bc37283dcaa5ca1d0ca7acc0694261781305d3a621b05a6e4a261c00"

build() {
    cd "$srcdir/muon-0.7.0"

    python3 "$srcdir/muon-patches/apply.py" "$PWD"

    find src -type f -name '*.c' -exec sed -E -i \
        's/CLR\([^)]*\)/""/g' {} +

    CC=cc ./bootstrap.sh build
}

package() {
    cd "$srcdir/muon-0.7.0"

    install -d "$pkgdir/usr/bin"
    install -m 755 build/muon-bootstrap "$pkgdir/usr/bin/muon"
}
