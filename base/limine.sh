pkgname=limine
pkgver=0.1
pkgrel=68
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r68.tar.gz"
sha256="298e2e32bef62a3a9beea47e10045972fdd3003b7010104240577703e2c69665"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
