pkgname=ca-certificates
pkgver=0.9
pkgrel=49
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r49.tar.gz"
sha256="4ad3df39b503ca67130bd49a9e0fabcb3f74c81b088214fe2faebd81c8abb9e5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
