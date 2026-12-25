pkgname=nirmala-tests
pkgver=0.9
pkgrel=47
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r47.tar.gz"
sha256="e08490511a5eacee8cc2758865f4093180c57a65c1dd92e092898b3917bfa1b7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
