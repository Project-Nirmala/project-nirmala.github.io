pkgname=awk-bin
pkgver=0.1
pkgrel=63
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r63.tar.gz"
sha256="c129ae0f84f7f163d10fb7d60f36523d310e2ac9c07f3e1b97ccf620a864022f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
