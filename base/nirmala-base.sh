pkgname=nirmala-base
pkgver=0.1
pkgrel=72
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r72.tar.gz"
sha256="5ebad0fd95255d1b32924644761b4bb2155fe9db781e0ed957c33d56e347d0f3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
