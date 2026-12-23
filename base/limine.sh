pkgname=limine
pkgver=0.9
pkgrel=43
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r43.tar.gz"
sha256="6bf8ab75fb8252b0ceab98161cf338e7fe8f12ddc69996ee01c454556db3d0e4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
