class LesspipePlus < Formula
  desc "Input filter for less with explicit paths and parser allow-lists"
  homepage "https://github.com/matoi/lesspipe"
  url "https://github.com/matoi/lesspipe/archive/refs/tags/2.30-plus.1.tar.gz"
  version "2.30-plus.1"
  sha256 "39a04d712cf3b707500435b6ee591535ade2550f65f32b8e17681bc393639347"
  license all_of: [
    "GPL-2.0-only",
    "GPL-2.0-or-later", # sxw2txt
    "MIT", # code2color
    any_of: ["Artistic-1.0-Perl", "GPL-1.0-or-later"], # vimcolor
  ]
  head "https://github.com/matoi/lesspipe.git", branch: "plus"

  uses_from_macos "zsh" => :build
  uses_from_macos "perl"

  on_macos do
    depends_on "bash"
  end

  conflicts_with "lesspipe", because: "both install lesspipe executables"

  def install
    system "./configure", "--prefix=#{prefix}", "--shell=bash"
    system "make", "install"
  end

  test do
    assert_equal "lesspipe-plus 2.30-plus.1 (based on lesspipe 2.30)\n",
                 shell_output("#{bin}/lesspipe.sh --version")
    assert_match "LESSPIPE_ALLOWED_COMMANDS", (bin/"lesspipe.sh").read
    assert_match "LESSOPEN", shell_output("#{bin}/lesspipe.sh")
  end
end
