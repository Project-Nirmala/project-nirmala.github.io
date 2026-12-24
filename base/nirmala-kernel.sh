pkgname=nirmala-kernel
pkgver=0.9
pkgrel=47
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r47.tar.gz"
sha256="ff548b3b18bfba7c1ada5f887dd53c10664c4a94d54dbb99662a76b79421c1e3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
