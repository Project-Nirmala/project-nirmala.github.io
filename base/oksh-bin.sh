pkgname=oksh-bin
pkgver=0.1
pkgrel=70
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r70.tar.gz"
sha256="dec652ec00578802f08cd60639514d9a29f78feabda90bdbad1def30eafcd8eb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
