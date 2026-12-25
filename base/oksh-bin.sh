pkgname=oksh-bin
pkgver=0.9
pkgrel=49
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r49.tar.gz"
sha256="052de9150ba861fbac61f4e7832fbff663f67a41541ffc9d43e6cb6026b4555d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
