pkgname=limine
pkgver=0.9
pkgrel=36
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r36.tar.gz"
sha256="de14a96f6707326be6cd7332dcd5e1c6f7e403e95baf75ab9baa5cedca90e799"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
