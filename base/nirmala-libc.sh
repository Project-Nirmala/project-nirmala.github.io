pkgname=nirmala-libc
pkgver=0.1
pkgrel=69
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r69.tar.gz"
sha256="083e1ca800a0452d1a522f9d49e9bfedef35fb2088dbacf12ed951196a37aa6f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
