pkgname=xtapps-bin
handle=xtapps
pkgver=1.0
pkgrel=1
pkgdesc="Xt apps: xeyes, xclock, xmessage (prebuilt)"
depends="xorgproto libx11 libxcb libxau libxdmcp libxext libice libsm libxt libxmu libxpm libxaw"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-xtapps-1.0-1/xtapps-1.0-1-x86_64.tar.gz"
sha256="3bd97799f4e8930f0cc1be43f0606688693fb8d624dfc36d09c6d1d159522cfe"

build() {
    :
}

package() {
    cp -R "$srcdir/xtapps-1.0-1/." "$pkgdir/"
}
