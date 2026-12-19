pkgname=nirpkg
pkgver=0.9
pkgrel=34
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r34.tar.gz"
sha256="aea8549f8c97f436fa1b2cafddee85578acbdb23e251089edcb2fa0b3e382bb5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
