pkgname=dash-bin
pkgver=0.9
pkgrel=49
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r49.tar.gz"
sha256="4295a440d7fb5c214158f45ba383a2921d1db88619917d2731aa4ef54f4255b9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
