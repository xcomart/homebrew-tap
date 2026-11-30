cask "rulogman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.8"
  sha256 arm:   "54b77e0ec6bdd9a9ecffb2feea73fcef793b88f85fbbda15756c3c3556f8379b",
         intel: "d710201f965e150de63619aad6159915c86b4c055658efc57fbbebce41eb0dd8"

  url "https://github.com/xcomart/rulogman/releases/download/v#{version}/rulogman-v#{version}-#{arch}-apple-darwin.tar.gz"
  name "rulogman"
  desc "GUI SSH terminal with a files panel, built-in editor and split panes"
  homepage "https://github.com/xcomart/rulogman"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "rulogman-v#{version}-#{arch}-apple-darwin/rulogman.app"

  # The bundle is ad-hoc signed, not notarized, so Gatekeeper refuses the
  # quarantined copy Homebrew downloads. The README's manual fix, done here.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "-r", "com.apple.quarantine", "{{appdir}}/rulogman.app"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/Library/Application Support/com.aihouse.rulogman",
    "~/Library/Caches/com.aihouse.rulogman",
    "~/Library/Preferences/com.aihouse.rulogman.plist",
    "~/Library/Saved Application State/com.aihouse.rulogman.savedState",
  ]
end
