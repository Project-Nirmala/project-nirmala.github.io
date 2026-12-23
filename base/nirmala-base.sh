pkgname=nirmala-base
pkgver=0.9
pkgrel=44
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r44.tar.gz"
sha256="a847eb18d56fed442664e490e9b27ba654390bd158503ab1404b9f2338a01948"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
