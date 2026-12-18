pkgname=nirmala-tests
pkgver=0.9
pkgrel=33
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r33.tar.gz"
sha256="4d31464b25c7653f00b72b3fd419c14688b184e76b8240320c2006e9b931647a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
