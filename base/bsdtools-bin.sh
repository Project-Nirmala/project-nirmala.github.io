pkgname=bsdtools-bin
pkgver=0.1
pkgrel=73
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r73.tar.gz"
sha256="b767efc70e5fe308a334c7b203b65bca46e45c11cab756fe48f2077465710933"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
