pkgname=nirmala-tests
pkgver=0.1
pkgrel=72
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r72.tar.gz"
sha256="1746cdfb2797659038a05039b79ed02d6d52250afea220a2fe16e4b218c7239a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
