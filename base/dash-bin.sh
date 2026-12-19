pkgname=dash-bin
pkgver=0.9
pkgrel=34
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r34.tar.gz"
sha256="ef1b84837114a758f1feb57b9da87e6581f25549e0bb8bfd66f115fa0b525221"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
