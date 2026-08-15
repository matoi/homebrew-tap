class EmacsLookup < Formula
  desc "Search interface for electronic dictionaries in Emacs"
  homepage "http://ikazuhiro.s206.xrea.com/staticpages/index.php/lookup"
  url "http://ikazuhiro.s206.xrea.com/filemgmt_data/files/lookup-1.4%2Bmedia-20250923.tar.gz"
  version "1.4+media-20250923"
  sha256 "d0298ff487d7b6a05cbc0695c8bcd716c5eee3d5a9c3ae177c2b3341aea08d90"
  license "GPL-2.0-or-later"

  depends_on "texinfo" => :build
  depends_on "d12frosted/emacs-plus/emacs-plus@30"
  depends_on "matoi/tap/eblook"

  def install
    emacs = formula_opt_bin("d12frosted/emacs-plus/emacs-plus@30")/"emacs"
    ENV["EMACS"] = emacs.to_s
    system "./configure", "--prefix=#{prefix}"
    system "make"
    # Upstream otherwise derives this from Emacs's data-directory and tries to
    # write into the emacs-plus Cellar rather than this formula's prefix.
    system "make", "install", "EMACS=#{emacs}",
           "logodir=#{share}/emacs/etc/lookup"
  end

  test do
    emacs = formula_opt_bin("d12frosted/emacs-plus/emacs-plus@30")/"emacs"
    lisp = share/"emacs/site-lisp/lookup"
    output = shell_output(
      "#{emacs} --batch -Q -L #{lisp} " \
      "--eval '(progn (require (quote lookup)) (princ lookup-version))'",
    )
    assert_match version.to_s, output
  end
end
