pkgname=oksh-bin
pkgver=0.9
pkgrel=61
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r61.tar.gz"
sha256="3c5d2cf6c969bd240b8e7255f95c2a5dd337d6c004e4bd3fd1c6919a8cf38163"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
