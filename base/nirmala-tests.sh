pkgname=nirmala-tests
pkgver=0.1
pkgrel=66
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r66.tar.gz"
sha256="36d80d35b4e2678d859c91bf6149175a57ade6cdd1fd5d1c2e23d6d9191ffbf0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
