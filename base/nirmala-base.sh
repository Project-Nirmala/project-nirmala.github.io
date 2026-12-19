pkgname=nirmala-base
pkgver=0.9
pkgrel=34
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r34.tar.gz"
sha256="cd6968e9a34f569dbf175272f42b00ebc9f437cd7aa26d1dd3fb8d7cb748077b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
