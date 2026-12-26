pkgname=limine
pkgver=0.9
pkgrel=51
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r51.tar.gz"
sha256="72bb91a0c6c6a6a472350c768b50fad18db0e7779348e4695a0f2141fdb6eecd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
