pkgname=nirmala-core
pkgver=0.1
pkgrel=72
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r72.tar.gz"
sha256="efa659157d61e665370d634087bfed617e85a33cd1dcbe4106d66bcc828434ed"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
