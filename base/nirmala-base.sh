pkgname=nirmala-base
pkgver=0.1
pkgrel=63
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r63.tar.gz"
sha256="2fc2ccd0ed7b551a23fbde298a3b8ae979160aba23ee9272487979e5c605c730"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
