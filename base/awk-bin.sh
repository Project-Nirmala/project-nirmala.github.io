pkgname=awk-bin
pkgver=0.9
pkgrel=51
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r51.tar.gz"
sha256="67e83335d9c3eb31901a446664f9a761561973e623e489a76d943a6146571500"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
