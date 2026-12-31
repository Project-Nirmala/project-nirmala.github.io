pkgname=nirmala-core
pkgver=0.1
pkgrel=71
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r71.tar.gz"
sha256="c696cff46481b9fdfbd173aa3c4255c3e22ca5a136d242e4b295ad02a2b2d48f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
