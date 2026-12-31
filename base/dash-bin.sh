pkgname=dash-bin
pkgver=0.1
pkgrel=69
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r69.tar.gz"
sha256="7097dfc8fa77b0f94ea754e0fcd9dca46bb0c5f612d62876ba904f49f919e896"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
