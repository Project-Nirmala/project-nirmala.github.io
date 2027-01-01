pkgname=oksh-bin
pkgver=0.1
pkgrel=72
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r72.tar.gz"
sha256="f07c13e3e09a0367158be1b82c5377da811c4a163c85360c2c10cd3a6cd676c8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
