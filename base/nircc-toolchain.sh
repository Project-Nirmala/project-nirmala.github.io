pkgname=nircc-toolchain
pkgver=0.9
pkgrel=51
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r51.tar.gz"
sha256="9e556174e1c9efdca1a48b8ea6980274e9fe6a1967b8fb57131dbaaf2fa3e8ff"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
