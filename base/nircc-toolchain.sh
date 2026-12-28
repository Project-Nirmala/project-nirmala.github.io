pkgname=nircc-toolchain
pkgver=0.9
pkgrel=61
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r61.tar.gz"
sha256="63f906b76e785dae2d6d1c4156b4ef8f9f8f00bb529efe45b7d436b573e6b87f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
