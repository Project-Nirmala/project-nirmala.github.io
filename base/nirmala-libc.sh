pkgname=nirmala-libc
pkgver=0.1
pkgrel=72
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r72.tar.gz"
sha256="8b96d1644f76a376af05c4fa272cc9ffb14f3ee20d7f8532b65fd421edfe92f7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
