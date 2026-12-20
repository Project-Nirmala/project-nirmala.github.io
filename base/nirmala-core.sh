pkgname=nirmala-core
pkgver=0.9
pkgrel=36
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r36.tar.gz"
sha256="ab8e217e046a5a939f401ebd4539348f18878d31ecf2346b87e5c6762ffbd4ad"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
