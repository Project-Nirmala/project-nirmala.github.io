pkgname=curl-bin
pkgver=0.9
pkgrel=33
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r33.tar.gz"
sha256="ca308d0b74dd963ec146302773d75c22c82d17ec2824f88bace59ebc6742b660"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
