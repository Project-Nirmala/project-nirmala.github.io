pkgname=limine
pkgver=0.9
pkgrel=51
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r51.tar.gz"
sha256="5e39ec2fd3806d687c0d6df6dd513f1ee3919edb417720c020a761809fde4bc7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
