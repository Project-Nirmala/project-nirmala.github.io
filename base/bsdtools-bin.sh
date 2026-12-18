pkgname=bsdtools-bin
pkgver=0.9
pkgrel=33
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r33.tar.gz"
sha256="5ca20c1c9d1eae18ed05f1caf9c882ad477bdb1537f614d1b10496d928794a56"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
