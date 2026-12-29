pkgname=ca-certificates
pkgver=0.1
pkgrel=64
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r64.tar.gz"
sha256="5515cbdf7b9bc1f15f7ec2a5032821457e8111ba4adb90c43586145f56c08ac4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
