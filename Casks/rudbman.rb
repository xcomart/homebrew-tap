cask "rudbman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.14"
  sha256 arm:   "716b465bb4d80f65e623075361596793ee0ad64d183ae1a266e229a73ea1e050",
         intel: "1b23f7d575256e54217eb1e4870c5ccabda980d197cabe483185508ca30efe4e"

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
