pkgname=bsdtools-bin
pkgver=0.9
pkgrel=49
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r49.tar.gz"
sha256="0fd7a3271278f17a863fe37145f2dafdbb8760c595c11920e1a2136c114d749f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
