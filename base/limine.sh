pkgname=limine
pkgver=0.1
pkgrel=62
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r62.tar.gz"
sha256="b5bb4ff5797e07d0ac1735d106c8836035408461f7041754f4bf874eb2f16d32"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
