pkgname=nirmala-core
pkgver=0.1
pkgrel=67
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r67.tar.gz"
sha256="5d7546c074f8d4f559d025455ff24bcee839b75c9c5994ee89aae4bd30ff3a8a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
