pkgname=gzip-bin
pkgver=0.9
pkgrel=47
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r47.tar.gz"
sha256="1635bab85bd0ca508e55bb5918215b8d1255a276f7a907e46ab124fed2ac6f40"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
