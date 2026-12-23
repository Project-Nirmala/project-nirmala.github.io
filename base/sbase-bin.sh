pkgname=sbase-bin
pkgver=0.9
pkgrel=43
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r43.tar.gz"
sha256="cd2da238b7616f40abb722b5634b7361e2fa2471bf87ee956f8dd1f66795d0f9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
