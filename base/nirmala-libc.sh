pkgname=nirmala-libc
pkgver=0.9
pkgrel=34
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r34.tar.gz"
sha256="35ff8edd242277e4ec4809728339a22a6c3e5e36710280c301b4481fd912291a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
