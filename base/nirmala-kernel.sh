pkgname=nirmala-kernel
pkgver=0.9
pkgrel=35
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r35.tar.gz"
sha256="3ac99395457f2161b8c95b25282e37961fce10cc4c460af9275bb7ac0cd69ede"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
