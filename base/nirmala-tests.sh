pkgname=nirmala-tests
pkgver=0.1
pkgrel=62
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r62.tar.gz"
sha256="f176a144cdda1a3ef842f647b897d52b2fc5312ad0926525485eeaca901483eb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
