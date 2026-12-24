pkgname=oksh-bin
pkgver=0.9
pkgrel=1
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r1.tar.gz"
sha256="e4f1c4a68534d022f091746b45fe4f6715ce607ad8b051df62fa9d6c0b4d7c14"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
