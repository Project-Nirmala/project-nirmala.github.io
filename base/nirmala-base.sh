pkgname=nirmala-base
pkgver=0.9
pkgrel=43
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r43.tar.gz"
sha256="672d1a5c8c372432bf92811e314f6f1c1c1705d1bcb9d77f93a661afe8e93139"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
