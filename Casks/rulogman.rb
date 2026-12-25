cask "rulogman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.10"
  sha256 arm:   "b0e966e674e3e8ce70c3fff1b1341884f45bf3fbba2f39e137349f27f43ad52e",
         intel: "89e9b274548e7be03080f8fdbd13568e08674a066f4fbbfb4a89e7624727c3d1"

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
