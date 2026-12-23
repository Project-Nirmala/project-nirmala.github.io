pkgname=nirmala-kernel
pkgver=0.9
pkgrel=44
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r44.tar.gz"
sha256="26ebd00fe8a7543b85273eb8aa5c1d711f24946f2f220cc8fbfb673ad3b0309b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
