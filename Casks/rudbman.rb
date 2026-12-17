cask "rudbman" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.13"
  sha256 arm:   "7efa04b9b2a015df265da63b5f6f9b583bf9c2ed5aefe8d73c9fefe3071d78aa",
         intel: "30990868ca66689bf86dad8952de213fd80ffc4895b46c4400cfcbfe677d8997"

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
