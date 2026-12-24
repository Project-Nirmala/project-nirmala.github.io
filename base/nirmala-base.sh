pkgname=nirmala-base
pkgver=0.9
pkgrel=1
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r1.tar.gz"
sha256="4482acafae0ca3cd225c400a6a5bd5432e9c327c2518a1b1ab8e5c48e97ba937"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
