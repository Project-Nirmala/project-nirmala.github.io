pkgname=nirmala-base
pkgver=0.9
pkgrel=49
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r49.tar.gz"
sha256="4e7e2b683747f0fdfa67b04062118c60dbfa9bd66a996e8d737f029be254e4c2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
