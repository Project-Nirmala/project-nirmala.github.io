pkgname=nirmala-tests
pkgver=0.1
pkgrel=64
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r64.tar.gz"
sha256="64a136c2202b706721c60da3340d5c1af8df5dd4db80bdff98d078fac84b2fb3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
