pkgname=nirmala-base
pkgver=0.9
pkgrel=33
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r33.tar.gz"
sha256="f825e19b075b63bcc24dc2ecb51c3348ab52148f05e26e361adec7dc0c139bcd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
