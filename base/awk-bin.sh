pkgname=awk-bin
pkgver=0.9
pkgrel=1
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r1.tar.gz"
sha256="d6bf9fe8b0a8c33c80d697577e15091e02f9f662415b58d3e5614d03b7badc54"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
