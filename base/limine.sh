pkgname=limine
pkgver=0.1
pkgrel=72
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r72.tar.gz"
sha256="40466c106098858c1056a9081e6466de98c514b94c9a096fd889dcbf46ecf2db"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
