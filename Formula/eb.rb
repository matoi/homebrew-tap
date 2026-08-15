class Eb < Formula
  desc "Library for accessing CD-ROM books in EB, EBG, and EPWING formats"
  homepage "https://sources.debian.org/src/eb/"
  url "https://deb.debian.org/debian/pool/main/e/eb/eb_4.4.3.orig.tar.bz2"
  version "4.4.3"
  sha256 "abe710a77c6fc3588232977bb2f30a2e69ddfbe9fa8d0b05b0d67d95e36f4b5f"
  license "BSD-3-Clause"

  uses_from_macos "libiconv"
  uses_from_macos "zlib"

  def install
    # EB predates C23 and still contains K&R-style function definitions.
    ENV.append_to_cflags "-std=gnu17"
    system "./configure",
           "--disable-dependency-tracking",
           "--disable-nls",
           "--prefix=#{prefix}"
    system "make", "install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ebinfo --version")
  end
end
