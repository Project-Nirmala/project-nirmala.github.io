pkgname=awk-bin
pkgver=0.9
pkgrel=44
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r44.tar.gz"
sha256="130cc227f000139a9eeaddd7ecaaa6a99cccceea2c18a966cc8959ab63e97fab"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
