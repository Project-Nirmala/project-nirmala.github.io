pkgname=nirmala-kernel
pkgver=0.9
pkgrel=51
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r51.tar.gz"
sha256="01eeef12adb3bd32d1432f01ac0c7d718e0ff38816e57485cf1daf2e73ae1017"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
