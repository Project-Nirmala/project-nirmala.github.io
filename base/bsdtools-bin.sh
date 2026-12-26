pkgname=bsdtools-bin
pkgver=0.9
pkgrel=51
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r51.tar.gz"
sha256="bc9a43a1da4c459f1919c69955d9bdb91590c83ee396b3363421010c33d42baf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
