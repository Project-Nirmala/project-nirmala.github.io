pkgname=nirmala-base
pkgver=0.1
pkgrel=66
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r66.tar.gz"
sha256="8211ea3a19a312846b8baa942329be5a6f07d73eedf3492299abf8ff43e7dfe6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
