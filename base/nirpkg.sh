pkgname=nirpkg
pkgver=0.9
pkgrel=34
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r34.tar.gz"
sha256="040da921ca406cac6cfb841349419f001671d272d77b799b6c08cd89a7b03c0b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
