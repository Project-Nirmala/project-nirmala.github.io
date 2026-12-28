pkgname=curl-bin
pkgver=0.9
pkgrel=61
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r61.tar.gz"
sha256="334d70e73dee70d444c48a1b5c4f3e8ae7b84af392cd87bd84574044b17327d0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
