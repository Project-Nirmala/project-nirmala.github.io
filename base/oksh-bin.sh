pkgname=oksh-bin
pkgver=0.9
pkgrel=49
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r49.tar.gz"
sha256="ff12462f709f6cb2fd786e3d32fd84dd682a646b4616f8fa4a9d8c8d4f4cc29c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
