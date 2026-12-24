pkgname=git-bin
handle=git
pkgver=2.47.1
pkgrel=1
pkgdesc="git (local repositories, no network transports) built from source (prebuilt)"
depends="zlib"
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-git-2.47.1-1/git-2.47.1-1-x86_64.tar.gz"
sha256="9d9de54f0057b9d1722cb83bae75a03f97c9ac8f9caf97b5255fd1148714bf04"

build() {
    :
}

package() {
    cp -R "$srcdir/git-2.47.1-1/." "$pkgdir/"
}
