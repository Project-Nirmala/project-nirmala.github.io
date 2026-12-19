pkgname=sbase-bin
pkgver=0.9
pkgrel=34
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r34.tar.gz"
sha256="eb3645c7837a8edec9f8b121d096b15f76527aab8943384eb2b628489b122c0d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
