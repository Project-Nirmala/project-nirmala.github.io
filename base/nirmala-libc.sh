pkgname=nirmala-libc
pkgver=0.1
pkgrel=73
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r73.tar.gz"
sha256="f819fa800c08a47a2d4ed0708ddf9a85cb1a617c0a0dce48f6ddec3b3d5c63de"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
