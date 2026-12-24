pkgname=nirmala-base
pkgver=0.9
pkgrel=47
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r47.tar.gz"
sha256="e53e36c99b0f91a81686fd870cbc730818624422ed6a46fd4baa104b415b24f2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
