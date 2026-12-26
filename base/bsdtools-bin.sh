pkgname=bsdtools-bin
pkgver=0.9
pkgrel=51
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r51.tar.gz"
sha256="62509e009394b6b586d78303d71ecfcb15107a1b0b25a0788593314daf2fe720"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
