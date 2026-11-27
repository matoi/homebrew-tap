class ChordisBridge < Formula
  desc "Host OS IME sync helper for zmk-chord-input-system (Chordis)"
  homepage "https://github.com/matoi/chordis-bridge"
  url "https://github.com/matoi/chordis-bridge.git",
      tag:      "v0.1.0",
      revision: "ab952337529578b673d042a754e8884c76416651"
  license "MIT"
  head "https://github.com/matoi/chordis-bridge.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "app")
  end

  service do
    run [opt_bin/"chordis-bridge", "--log-file", var/"log/chordis-bridge.log"]
    keep_alive successful_exit: false
    process_type :interactive
    error_log_path var/"log/chordis-bridge.log.stderr"
  end

  test do
    assert_match "chordis-bridge #{version}", shell_output("#{bin}/chordis-bridge --version")
    assert_match "Host OS IME sync for zmk-chord-input-system", shell_output("#{bin}/chordis-bridge --help")
  end
end
