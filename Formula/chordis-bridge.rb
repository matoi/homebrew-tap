class ChordisBridge < Formula
  desc "Host OS IME sync helper for zmk-chord-input-system (Chordis)"
  homepage "https://github.com/matoi/chordis-bridge"
  url "https://github.com/matoi/chordis-bridge.git",
      tag:      "v0.1.0",
      revision: "83c463401b896e178c5b8703e2883c95b78bd0b6"
  license "MIT"
  head "https://github.com/matoi/chordis-bridge.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "app")
  end

  def caveats
    <<~EOS
      Configuration file (used by `brew services` at startup):
        ~/.config/chordis-bridge/config.toml

      Example config.toml:
        disable_chord_layer = false

        [input_sources.overrides]
        "com.google.inputmethod.Japanese.base" = true
        "com.google.inputmethod.Japanese.Roman" = false

      Toggling "Disable Chord Input Layer" in the menu bar applies to the
      current session only and does not modify config.toml. To change the
      startup default, edit config.toml directly (then choose "Reload Config").

      CLI startup options (`chordis-bridge --help` for full list):
        chordis-bridge --headless --debug       # terminal mode with verbose logs
        chordis-bridge --disable-chord-layer    # start in default layout mode
        chordis-bridge --enable-chord-layer     # start with Chord Input layer ON
        chordis-bridge --config <PATH>          # use a custom config.toml
        chordis-bridge --log-file <PATH>        # write rotating timestamped logs

      Service logs (when running via `brew services`):
        #{var}/log/chordis-bridge.log
    EOS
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
