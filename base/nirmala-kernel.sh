pkgname=nirmala-kernel
pkgver=0.1
pkgrel=62
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r62.tar.gz"
sha256="140959398c2fb0218840ccdbd805e06617a236290ff020cd71fdc656f6af1379"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
