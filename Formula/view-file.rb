class ViewFile < Formula
  desc "Format-aware terminal and macOS file viewer"
  homepage "https://github.com/matoi/view-file"
  url "https://github.com/matoi/view-file.git",
      revision: "c6f60e8eefd1103a672cdfa69e04f3d3ac3accbb"
  version "0.2.0"
  license "GPL-3.0-or-later"
  revision 1
  head "https://github.com/matoi/view-file.git", branch: "main"

  depends_on "bat"
  depends_on "glow"
  depends_on "jq"
  depends_on :macos
  depends_on "matoi/tap/less-migemo"
  depends_on "matoi/tap/lesspipe-plus"
  depends_on "nkf"
  depends_on "pandoc"

  def install
    bin.install "bin/view-file"
    bin.install_symlink "view-file" => "vf"
  end

  test do
    assert_equal "view-file 0.2.0\n", shell_output("#{bin}/view-file --version")
    assert_match "usage: view-file", shell_output("#{bin}/view-file --help 2>&1")
    assert_match "usage: view-file", shell_output("#{bin}/vf --help 2>&1")
    assert_match "hello", pipe_output("#{bin}/view-file --type source -", "hello\n")
  end
end
