pkgname=oksh-bin
pkgver=0.9
pkgrel=52
pkgdesc="The oksh shell with history and line editing"
depends="nirmala-libc"
source="dist/oksh-bin-0.9-r52.tar.gz"
sha256="4477badbe500de362833a8a3d707c41c10e601441e08dccb8d93dd0451e4112c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
