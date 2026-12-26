pkgname=nirmala-core
pkgver=0.9
pkgrel=51
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r51.tar.gz"
sha256="03bfe7b19b7b0c9b614525acb2476cedb7996bec92029e6ee2fab5c6bf36632b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
