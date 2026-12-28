pkgname=nirmala-base
pkgver=0.1
pkgrel=62
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r62.tar.gz"
sha256="a0a4bd0772c42e203269008ba29179a61ec71d4dda2f347a4602f397ba250768"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
