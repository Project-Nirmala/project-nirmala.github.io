pkgname=oksh-bin
pkgver=0.9
pkgrel=44
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r44.tar.gz"
sha256="ee0c0c4096d826de7651c87f578ef829e993ed5d38ab2892e0f2c9818b3e99d9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
