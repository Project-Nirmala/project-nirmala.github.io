pkgname=nirmala-libc
pkgver=0.1
pkgrel=63
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r63.tar.gz"
sha256="ca70d56a7b3baa9b140f5965b9284650a4d6eb490cd418168a937bb76f81aa7e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
