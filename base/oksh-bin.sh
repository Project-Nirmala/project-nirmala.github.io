pkgname=oksh-bin
pkgver=0.9
pkgrel=47
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r47.tar.gz"
sha256="b727089229450028054035a98bd2d4239935d657150b9ee495956fe6611f968f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
