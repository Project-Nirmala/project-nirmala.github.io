pkgname=gzip-bin
pkgver=0.9
pkgrel=51
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.9-r51.tar.gz"
sha256="e0eaaa4054cd7042008c65e723f9e82f748e68ea3a569b595e525ceef6ade1c0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
