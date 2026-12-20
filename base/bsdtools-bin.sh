pkgname=bsdtools-bin
pkgver=0.9
pkgrel=36
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r36.tar.gz"
sha256="053aaa365f08a1468f272c59ec6743e02d8c7fd5701742800f93fe8b84a5e36f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
