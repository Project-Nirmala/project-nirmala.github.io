pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="b8a180a30b8dce54e4505c9a9afa3932b20e3d9219b2f1ac0fc3c406d0f27f98"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
