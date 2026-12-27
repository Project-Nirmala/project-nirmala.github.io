pkgname=nirmala-base
pkgver=0.9
pkgrel=52
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r52.tar.gz"
sha256="6ba46775de529670fca8c539dc42cef3b74b8b0571def802fef82b68ba0d0b61"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
