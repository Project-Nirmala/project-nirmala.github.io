pkgname=libepoxy
pkgver=1.5.10
pkgrel=1
pkgdesc="No-op OpenGL dispatch library (static)"
depends="devel"
source="https://github.com/anholt/libepoxy/archive/refs/tags/1.5.10.tar.gz dist/libepoxy-stub-1.tar.gz"
sha256="a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15 413c43a1111a4d3af21472b2bd04bbf8085186a344b90d977ccfdef654c6161c"

build() {
    cd "$srcdir/libepoxy-1.5.10"

    python3 src/gen_dispatch.py --outputdir include/epoxy registry/gl.xml
    python3 "$srcdir/libepoxy-stub/gen.py" include/epoxy/gl_generated.h stub.c
    cc -O2 -ffunction-sections -fdata-sections -Iinclude -c stub.c -o stub.o
    ar rcs libepoxy.a stub.o
}

package() {
    cd "$srcdir/libepoxy-1.5.10"

    mkdir -p "$pkgdir/usr/include/epoxy" "$pkgdir/usr/lib/pkgconfig"
    cp include/epoxy/common.h include/epoxy/gl.h include/epoxy/gl_generated.h \
        "$pkgdir/usr/include/epoxy/"
    cp libepoxy.a "$pkgdir/usr/lib/"
    printf '%s\n' 'prefix=/usr' 'libdir=${prefix}/lib' 'includedir=${prefix}/include' \
        'epoxy_has_egl=0' 'epoxy_has_glx=0' 'epoxy_has_wgl=0' '' \
        'Name: epoxy' 'Description: No-op OpenGL dispatch library' 'Version: 1.5.10' \
        'Libs: -L${libdir} -lepoxy' 'Cflags: -I${includedir}' \
        > "$pkgdir/usr/lib/pkgconfig/epoxy.pc"
}
