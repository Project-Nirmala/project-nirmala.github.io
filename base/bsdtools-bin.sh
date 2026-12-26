pkgname=bsdtools-bin
pkgver=0.9
pkgrel=49
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r49.tar.gz"
sha256="58833ccb3e0155795819793789c6039b04aa0178469d3f077540de48a0f1b264"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
