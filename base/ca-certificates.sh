pkgname=ca-certificates
pkgver=0.9
pkgrel=51
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r51.tar.gz"
sha256="f7f42cd70757a5174a42e83ce7440907e4e376dd0c9954daeab1d9e494449527"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
