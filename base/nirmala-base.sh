pkgname=nirmala-base
pkgver=0.1
pkgrel=69
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r69.tar.gz"
sha256="7e62ef8581254fcbaa2314ef3dcaedb4a4c17638d1e1f381ba8c168ffc8af879"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
