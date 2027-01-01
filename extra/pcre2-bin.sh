pkgname=pcre2-bin
handle=pcre2
pkgver=10.44
pkgrel=1
pkgdesc="PCRE2 library (static, 8-bit) and pcre2grep built from source (prebuilt)"
depends=""
source="https://github.com/Project-Nirmala/project-nirmala.github.io/releases/download/bin-pcre2-10.44-1/pcre2-10.44-1-x86_64.tar.gz"
sha256="78358876a26a20b2406a57e3dfa58b8bb69a9d2a40d02173d12b2f841bc641db"

build() {
    :
}

package() {
    cp -R "$srcdir/pcre2-10.44-1/." "$pkgdir/"
}
