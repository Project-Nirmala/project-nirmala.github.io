pkgname=oksh-bin
pkgver=0.1
pkgrel=73
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.1-r73.tar.gz"
sha256="6ead59dd2aadfe6bcb1b599ab2cbd18795083000e83046a3abbbb6d5cd57eb3e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
