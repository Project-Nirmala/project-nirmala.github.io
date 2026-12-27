pkgname=curl-bin
pkgver=0.9
pkgrel=51
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r51.tar.gz"
sha256="af46eb3a950fc6c42bee5b73e352518dd9a7bc714f80d6e87eee8e7b0ccef661"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
