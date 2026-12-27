pkgname=ca-certificates
pkgver=0.9
pkgrel=56
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r56.tar.gz"
sha256="3bc5eed721bd527711c652b901aa4f2860351da374aafa742c9e278b21834967"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
