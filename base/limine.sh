pkgname=limine
pkgver=0.9
pkgrel=47
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r47.tar.gz"
sha256="c88839d34a1084e470728e350274e2b087f417db44f3c52012b0181002f7b513"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
