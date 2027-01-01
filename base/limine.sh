pkgname=limine
pkgver=0.1
pkgrel=72
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r72.tar.gz"
sha256="dd4978d91006bec62250a1e3e2f65c8bafd8b58cd858eb5f9c00385f05d0f04d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
