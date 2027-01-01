pkgname=nirmala-core
pkgver=0.1
pkgrel=72
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r72.tar.gz"
sha256="132f44082be1e561fdab99c398503dbd9a11de38da76206ec98faf870cb153d7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
