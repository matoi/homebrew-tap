class EmacsLookup < Formula
  desc "Search interface for electronic dictionaries in Emacs"
  homepage "http://ikazuhiro.s206.xrea.com/staticpages/index.php/lookup"
  url "http://ikazuhiro.s206.xrea.com/filemgmt_data/files/lookup-1.4%2Bmedia-20250923.tar.gz"
  version "1.4+media-20250923"
  sha256 "d0298ff487d7b6a05cbc0695c8bcd716c5eee3d5a9c3ae177c2b3341aea08d90"
  license "GPL-2.0-or-later"

  EMACS_PLUS_FORMULAE = %w[
    d12frosted/emacs-plus/emacs-plus@31
    d12frosted/emacs-plus/emacs-plus@30
  ].freeze

  def self.emacs_plus_formula
    EMACS_PLUS_FORMULAE.find do |formula_name|
      Utils::Path.formula_any_version_installed?(formula_name)
    end || EMACS_PLUS_FORMULAE.first
  end

  depends_on "texinfo" => :build
  depends_on emacs_plus_formula
  depends_on "matoi/tap/eblook"

  def emacs_executable
    EMACS_PLUS_FORMULAE.each do |formula_name|
      candidate = formula_opt_bin(formula_name)/"emacs"
      return candidate if candidate.exist?
    end
    formula_opt_bin(self.class.emacs_plus_formula)/"emacs"
  end

  def install
    emacs = emacs_executable
    ENV["EMACS"] = emacs.to_s
    system "./configure", "--prefix=#{prefix}"
    system "make"
    # Upstream otherwise derives this from Emacs's data-directory and tries to
    # write into the emacs-plus Cellar rather than this formula's prefix.
    system "make", "install", "EMACS=#{emacs}",
           "logodir=#{share}/emacs/etc/lookup"
  end

  test do
    emacs = emacs_executable
    lisp = share/"emacs/site-lisp/lookup"
    output = shell_output(
      "#{emacs} --batch -Q -L #{lisp} " \
      "--eval '(progn (require (quote lookup)) (princ lookup-version))'",
    )
    assert_match version.to_s, output
  end
end
