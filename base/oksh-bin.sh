pkgname=oksh-bin
pkgver=0.1
pkgrel=66
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r66.tar.gz"
sha256="bace47557d08cffe17448cffac66bd9029bbbe952d00daaec5227f4931a3a623"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
