pkgname=oksh-bin
pkgver=0.1
pkgrel=72
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r72.tar.gz"
sha256="cecd5f99651e67f4f8a03b6bca813fa7fea16a1f3fdaac9e15ef23622a4edeca"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
