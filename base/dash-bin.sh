pkgname=dash-bin
pkgver=0.9
pkgrel=35
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r35.tar.gz"
sha256="f78c4c0760eb1dedea7e6ae37a9b699732547237c0a083665e4926cf730ad084"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
