pkgname=nirmala-libc
pkgver=0.1
pkgrel=72
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r72.tar.gz"
sha256="f8c4cd37d14673e4952fe4531205fcb46a58ff04089215676455d567f92d09aa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
