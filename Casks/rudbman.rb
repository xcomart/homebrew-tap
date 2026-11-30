cask "rudbman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.12"
  sha256 arm:   "10b9358085519f9cfe377fe4ecedd8690f7a73db81af7e70b239a6799c8d81bd",
         intel: "5ed08d8defa2ad85c40201539606abdfb160ffa9fbc8d9eee450f697db5a04a7"

  url "https://github.com/xcomart/rudbman/releases/download/v#{version}/rudbman-v#{version}-#{arch}-apple-darwin.tar.gz"
  name "rudbman"
  desc "GUI database workbench for any database with a JDBC driver"
  homepage "https://github.com/xcomart/rudbman"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "rudbman-v#{version}-#{arch}-apple-darwin/rudbman.app"

  # The bundle is ad-hoc signed, not notarized, so Gatekeeper refuses the
  # quarantined copy Homebrew downloads. The README's manual fix, done here.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "-r", "com.apple.quarantine", "{{appdir}}/rudbman.app"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/Library/Application Support/rudbman",
    "~/Library/Caches/rudbman",
    "~/Library/Preferences/com.aihouse.rudbman.plist",
    "~/Library/Saved Application State/com.aihouse.rudbman.savedState",
  ]
end
