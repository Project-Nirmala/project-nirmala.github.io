pkgname=ca-certificates
pkgver=0.1
pkgrel=73
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r73.tar.gz"
sha256="a4e590f9995aa66d9870096f090b09f2595049d1e743a3dae3a664f84962c9b1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
