pkgname=twm
pkgver=1.0.10
pkgrel=1
pkgdesc="X.Org tab window manager"
depends="devel xorgproto libx11 libxcb libxau libxdmcp libxext libice libsm libxt libxmu st xorg-server"
source="http://archive.ubuntu.com/ubuntu/pool/universe/t/twm/twm_1.0.10.orig.tar.gz"
sha256="679a1d07078c918fa32454498dc15573b299bbb0f001499e213c408e4b2170f5"

build() {
    cd "$srcdir/twm-1.0.10/src"
    OBJS=
    for f in *.c; do
        echo "  CC $f"
        cc -O2 -D_DEFAULT_SOURCE -D_BSD_SOURCE -I. \
            -DXVENDORNAME='"The X.Org Foundation"' \
            -DXORG_RELEASE='"Release 1.0.10"' \
            -DSYSTEM_INIT_FILE='"/usr/share/X11/twm/system.twmrc"' \
            -DPACKAGE_STRING='"twm 1.0.10"' \
            -c "$f" -o "${f%.c}.o"
        OBJS="$OBJS ${f%.c}.o"
    done
    cc -o twm $OBJS -lXmu -lXt -lSM -lICE -lXext -lX11 -lxcb -lXau -lXdmcp
}

package() {
    cd "$srcdir/twm-1.0.10"
    mkdir -p "$pkgdir/usr/bin" "$pkgdir/usr/share/X11/twm"
    cp src/twm "$pkgdir/usr/bin/twm"
    chmod 755 "$pkgdir/usr/bin/twm"
    sed 's/xterm/st/g' src/system.twmrc > "$pkgdir/usr/share/X11/twm/system.twmrc"
}
