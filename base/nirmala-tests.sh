pkgname=nirmala-tests
pkgver=0.9
pkgrel=1
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r1.tar.gz"
sha256="2953346166c83b111d39a9906ff6fcf94ee04682ca885878c004be43574c0eb8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
