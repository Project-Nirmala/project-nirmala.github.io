pkgname=nircc-toolchain
pkgver=0.9
pkgrel=47
pkgdesc="C compiler, linker and make"
depends="nirmala-libc"
source="dist/nircc-toolchain-0.9-r47.tar.gz"
sha256="56caae942a10ca4659f21a8ab79a0ae9d412f95ec72ee277ab0f6c86b5701374"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
