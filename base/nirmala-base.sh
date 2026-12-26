pkgname=nirmala-base
pkgver=0.9
pkgrel=49
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r49.tar.gz"
sha256="e6e9abc2e9aaa6d5abbc901dfeafde50ab4d906161d6ff028b6c288a6d861601"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
