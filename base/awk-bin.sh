pkgname=awk-bin
pkgver=0.1
pkgrel=63
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r63.tar.gz"
sha256="8fb0960e281983debfd7fc87f5f2f80e1f39c13ca517c1a345277f76f9c5bb90"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
