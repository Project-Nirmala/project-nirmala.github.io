pkgname=nirmala-tests
pkgver=0.1
pkgrel=63
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r63.tar.gz"
sha256="954c86b4b0029eafd64d3bba29f8eb9b64a2398fe7153f9643027dda85e69beb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
