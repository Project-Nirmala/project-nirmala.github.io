pkgname=nirmala-base
pkgver=0.9
pkgrel=51
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r51.tar.gz"
sha256="44fcb219dfceade96d3299d8563d405384c19df7c5e4fd596d4c77d75cbba4d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
