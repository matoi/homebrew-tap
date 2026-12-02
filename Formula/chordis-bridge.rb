class ChordisBridge < Formula
  desc "Host OS IME sync helper for zmk-chord-input-system (Chordis)"
  homepage "https://github.com/matoi/chordis-bridge"
  url "https://github.com/matoi/chordis-bridge.git",
      tag:      "v0.4.0",
      revision: "af7d89bf892ad0c88042bde8ca8b3c8a4e52db1c"
  license "MIT"
  head "https://github.com/matoi/chordis-bridge.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "app")

    app_bundle = prefix/"ChordisBridge.app"
    contents = app_bundle/"Contents"
    macos_dir = contents/"MacOS"
    macos_dir.mkpath

    # Package the binary inside ChordisBridge.app and expose the CLI via symlink
    # so both the menu bar app and `chordis-bridge` CLI share one binary.
    mv bin/"chordis-bridge", macos_dir/"chordis-bridge"
    bin.install_symlink macos_dir/"chordis-bridge"

    (contents/"Info.plist").write <<~PLIST
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleDevelopmentRegion</key>
        <string>en</string>
        <key>CFBundleDisplayName</key>
        <string>Chordis Bridge</string>
        <key>CFBundleExecutable</key>
        <string>chordis-bridge</string>
        <key>CFBundleIdentifier</key>
        <string>com.matoi.chordis-bridge</string>
        <key>CFBundleInfoDictionaryVersion</key>
        <string>6.0</string>
        <key>CFBundleName</key>
        <string>ChordisBridge</string>
        <key>CFBundlePackageType</key>
        <string>APPL</string>
        <key>CFBundleShortVersionString</key>
        <string>#{version}</string>
        <key>CFBundleVersion</key>
        <string>#{version}</string>
        <key>LSMinimumSystemVersion</key>
        <string>13.0</string>
        <key>LSUIElement</key>
        <true/>
        <key>NSHighResolutionCapable</key>
        <true/>
      </dict>
      </plist>
    PLIST

    system "/usr/bin/codesign", "--force", "--deep", "--sign", "-", app_bundle
  end

  def caveats
    <<~EOS
      ChordisBridge.app has been installed at:
        #{opt_prefix}/ChordisBridge.app

      Formulas do not install apps into ~/Applications automatically.
      Choose one of the following ways to place it in ~/Applications
      (or substitute /Applications if you prefer):

      1. Finder Alias (Spotlight & app icon support without duplicating files;
         fails loudly once `brew upgrade` removes the old keg instead of
         silently running a stale copy — recreate after `brew upgrade`):
           mkdir -p ~/Applications
           rm -rf ~/Applications/ChordisBridge.app
           osascript -e "tell application \\"Finder\\" to make alias file to posix file \\"#{opt_prefix}/ChordisBridge.app\\" at posix file \\"$HOME/Applications\\" with properties {name:\\"ChordisBridge.app\\"}"

      2. Copy (best Spotlight & app icon integration; re-copy after
         `brew upgrade`, otherwise the stale copy keeps running unnoticed):
           mkdir -p ~/Applications
           rm -rf ~/Applications/ChordisBridge.app
           cp -R "#{opt_prefix}/ChordisBridge.app" ~/Applications/

      3. Symlink (automatically follows `brew upgrade`, though Spotlight and
         app icon display may not work properly):
           mkdir -p ~/Applications
           ln -sfn "#{opt_prefix}/ChordisBridge.app" ~/Applications/ChordisBridge.app

      Then launch it:
        open ~/Applications/ChordisBridge.app

      Enable "Launch at Login" from the menu bar icon to register it directly in
      macOS Login Items (no `brew services` or LaunchAgent daemon plist needed).

      If migrating from an earlier `brew services` install, stop and remove the
      legacy LaunchAgent once:
        brew services stop chordis-bridge
        rm -f ~/Library/LaunchAgents/sh.brew.chordis-bridge.plist

      Configuration file:
        ~/.config/chordis-bridge/config.toml

      Logs (written automatically when launched as ChordisBridge.app):
        ~/Library/Logs/chordis-bridge.log

      CLI startup options (`chordis-bridge --help` for full list):
        chordis-bridge --headless --debug       # terminal mode with verbose logs
        chordis-bridge --list-input-sources     # print enabled sources & IDs
        chordis-bridge --write-config           # write auto-generated config.toml
        chordis-bridge --disable-chord-layer    # start in default layout mode
        chordis-bridge --enable-chord-layer     # start with Chord Input layer ON
        chordis-bridge --config <PATH>          # use a custom config.toml
        chordis-bridge --log-file <PATH>        # write rotating timestamped logs
    EOS
  end

  test do
    assert_predicate prefix/"ChordisBridge.app/Contents/Info.plist", :exist?
    assert_predicate prefix/"ChordisBridge.app/Contents/MacOS/chordis-bridge", :executable?
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", prefix/"ChordisBridge.app"
    assert_match "chordis-bridge #{version}", shell_output("#{bin}/chordis-bridge --version")
    assert_match "Host OS input source sync for zmk-chord-input-system", shell_output("#{bin}/chordis-bridge --help")
  end
end
