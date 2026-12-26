pkgname=nirpkg
pkgver=0.9
pkgrel=49
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.9-r49.tar.gz"
sha256="07d474d9a704e94415fc9cf5de2267ea5f26fceb15b2709b58df69fb7044116f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
