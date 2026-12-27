pkgname=nirmala-tests
pkgver=0.9
pkgrel=51
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r51.tar.gz"
sha256="188c74aa6a26f4a3fb8fd8e6a16d6cefa96ee6c651896c251221fd5b2b586b5a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
