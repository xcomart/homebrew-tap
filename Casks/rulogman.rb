cask "rulogman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.9"
  sha256 arm:   "839d1d1798464489cd4b71becd60d1863b51d9715b486095eb416289db26cef4",
         intel: "0fa90f0d20a17a21ceda763d6885e069cf3ca58e2696c4052135562037350863"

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
