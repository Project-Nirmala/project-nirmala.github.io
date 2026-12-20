pkgname=nirmala-base
pkgver=0.9
pkgrel=36
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r36.tar.gz"
sha256="e5032fee364ce6486d0173284553ce65784046bc360f71417f6137c9de861802"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
