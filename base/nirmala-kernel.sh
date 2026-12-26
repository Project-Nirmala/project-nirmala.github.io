pkgname=nirmala-kernel
pkgver=0.9
pkgrel=49
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r49.tar.gz"
sha256="91d4255b672465af2543763d25b47f06cf88d0a6d9bfa04cbd325317f3d71af6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
