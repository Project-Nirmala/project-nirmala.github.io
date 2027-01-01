pkgname=nirmala-libc
pkgver=0.1
pkgrel=72
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r72.tar.gz"
sha256="4c2071ff54750db5205eb8f7796a3771bf8c44fdbaa337ad4795012a9ffe5265"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
