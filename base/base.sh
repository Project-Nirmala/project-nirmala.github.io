pkgname=base
pkgver=0.9
pkgrel=44
pkgdesc="Everything needed for a bootable NirmalaSYS system"
depends="nirmala-base nirmala-libc nirmala-core sbase-bin bsdtools-bin dash-bin oksh-bin gzip-bin awk-bin curl-bin ca-certificates nirpkg nircc-toolchain limine nirmala-kernel"
source=""
sha256=""

package() {
    mkdir -p "$pkgdir/usr/share/nirpkg/meta"
    echo "$pkgname $pkgver" > "$pkgdir/usr/share/nirpkg/meta/$pkgname"
}
