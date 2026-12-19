pkgname=nircc-toolchain
pkgver=0.9
pkgrel=34
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r34.tar.gz"
sha256="de4e256fd38793eec5b2a3e1120cf9665e5c4d6f3418d2fa06bf58070cc6245a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
