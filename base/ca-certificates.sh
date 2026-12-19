pkgname=ca-certificates
pkgver=0.9
pkgrel=34
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r34.tar.gz"
sha256="c192c6b80052c77deeb455e7e846460586eb6b65e072e5763aac5fb8bad607dd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
