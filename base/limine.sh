pkgname=limine
pkgver=0.9
pkgrel=51
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r51.tar.gz"
sha256="3b4f6cfcbe72188fcec8cf04f5c5857dfd73435a11b3f15a3f52f0b191821839"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
