pkgname=nirmala-libc
pkgver=0.9
pkgrel=35
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r35.tar.gz"
sha256="f1f58d01b8657d1c617e8008bf0d9e355a9a14f656be72f130327bdc944447d6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
