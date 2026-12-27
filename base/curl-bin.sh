pkgname=curl-bin
pkgver=0.9
pkgrel=56
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r56.tar.gz"
sha256="413435ce1b47f2ab5fc012838fea7399c11fe4950fd0aeaac5189dc956572757"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
