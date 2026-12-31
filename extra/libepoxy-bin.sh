pkgname=libepoxy-bin
handle=libepoxy
pkgver=1.5.10
pkgrel=1
pkgdesc="No-op OpenGL dispatch library (static) (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-libepoxy-1.5.10-1/libepoxy-1.5.10-1-x86_64.tar.gz"
sha256="57320999d58018f56014fadb6fc82d5c110f44c2b246ea141c612dcff2eb95d9"

build() {
    :
}

package() {
    cp -R "$srcdir/libepoxy-1.5.10-1/." "$pkgdir/"
}
