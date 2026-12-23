pkgname=oksh-bin
pkgver=0.9
pkgrel=44
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r44.tar.gz"
sha256="74f9613bbd2455c2fcd301f3a6ab6db2564abbd7f65749c70863279bc1c6ebb7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
