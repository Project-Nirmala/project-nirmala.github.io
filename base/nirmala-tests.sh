pkgname=nirmala-tests
pkgver=0.9
pkgrel=51
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r51.tar.gz"
sha256="930fb1f8d280a85da94e26931c25df4375fc519e6ce1a688fd2da7debddb46f4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
