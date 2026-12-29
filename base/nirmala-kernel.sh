pkgname=nirmala-kernel
pkgver=0.1
pkgrel=63
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r63.tar.gz"
sha256="466611157ad023b1e097e988a36260e6bf1f757bbd28894974900021eb700dc8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
