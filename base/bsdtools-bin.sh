pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="f625abe632c0cba9229c683e8f13b60a70b7ee956f07d7ca3962af34d19e08ca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
