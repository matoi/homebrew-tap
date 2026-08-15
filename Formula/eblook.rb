class Eblook < Formula
  desc "Command-line client for EB and EPWING dictionaries with media support"
  homepage "http://ikazuhiro.s206.xrea.com/staticpages/index.php/eblook"
  url "http://ikazuhiro.s206.xrea.com/filemgmt_data/files/eblook-1.6.1%2Bmedia-20220426.tar.gz"
  version "1.6.1+media-20220426"
  sha256 "e83c9521239ee046d37efa7b4cca356c1a3eac4e35a3153c90d6dd24c1cb0c0f"
  license "GPL-2.0-or-later"

  depends_on "matoi/tap/eb"

  uses_from_macos "libiconv"
  uses_from_macos "zlib"

  def install
    eb = Formula["matoi/tap/eb"]
    # EBLook also predates C23 and uses K&R-style function definitions.
    ENV.append_to_cflags "-std=gnu17"
    system "./configure",
           "--disable-dependency-tracking",
           "--prefix=#{prefix}",
           "--with-eb-conf=#{eb.etc}/eb.conf"
    system "make", "install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eblook --version")
  end
end
