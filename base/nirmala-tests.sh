pkgname=nirmala-tests
pkgver=0.1
pkgrel=69
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r69.tar.gz"
sha256="cf778cab3794594e1f22ddfd840807f0f07744b87afd5910282d42d110f75654"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
