pkgname=nirmala-base
pkgver=0.9
pkgrel=35
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r35.tar.gz"
sha256="e1ca313edf8203978be25a93a0a81aca5ba472029a2a2e9fbb2ef52fd2443d77"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
