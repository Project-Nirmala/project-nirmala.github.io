pkgname=nirmala-libc
pkgver=0.9
pkgrel=49
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r49.tar.gz"
sha256="812ba04452f0c5ce98de60f702e10e7358c55174e1d1f0a90426b59db577921f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
