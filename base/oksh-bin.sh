pkgname=oksh-bin
pkgver=0.9
pkgrel=1
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r1.tar.gz"
sha256="82b6d286336324d96d187da05a383e8816795da961b62ddc37eb28445c2a4fc4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
