pkgname=oksh-bin
pkgver=0.9
pkgrel=1
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r1.tar.gz"
sha256="41e801107f4818fb3327b42865e9a0c164d1532e920632f9ed2c71fa7f9930c9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
