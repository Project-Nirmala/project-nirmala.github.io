pkgname=nirmala-base
pkgver=0.9
pkgrel=33
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r33.tar.gz"
sha256="16d29c238817610dded9e55dae3420cb8cd36d84bd047e42bec5d4c4074378bc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
