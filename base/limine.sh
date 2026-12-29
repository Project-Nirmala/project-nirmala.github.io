pkgname=limine
pkgver=0.1
pkgrel=62
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r62.tar.gz"
sha256="bf9b775115edf6d9af1646671380174d33016ac03bf0316e7fad80461c34ba35"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
