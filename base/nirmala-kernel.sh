pkgname=nirmala-kernel
pkgver=0.9
pkgrel=36
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r36.tar.gz"
sha256="ed69acbdc07e074bc0e0583dab45d7b427b42721e206f748db253ab14d60d2be"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
