pkgname=dash-bin
pkgver=0.1
pkgrel=62
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r62.tar.gz"
sha256="a6ca56ebe3e2bc6fa2ec55bf9378bfd6381471cd40d7b4a3aee5fa61e1067adf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
