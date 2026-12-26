pkgname=nirmala-core
pkgver=0.9
pkgrel=49
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r49.tar.gz"
sha256="082486d1a6cde7217eef32f9419a91d07035d9568a81a372c3313db956b81a5b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
