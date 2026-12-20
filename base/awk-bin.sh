pkgname=awk-bin
pkgver=0.9
pkgrel=36
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r36.tar.gz"
sha256="56af9dcfb867c18d10a16bce3a54e8f4d4b648932773a3ea867f142af385509b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
