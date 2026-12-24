pkgname=oksh-bin
pkgver=0.9
pkgrel=47
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r47.tar.gz"
sha256="b4dcef7f1a462f5da8532225d3448ef7fc5eb58755b9dc369ca64dd44bd0300b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
