pkgname=nirmala-core
pkgver=0.9
pkgrel=1
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r1.tar.gz"
sha256="27ac9d0d269f1e7208315c4051568135eb501e14473d861178c071dff8a7114b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
