cask "rudbgen" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.11"
  sha256 arm:   "9e664313b004d002c15dd8c0ca00becc6aa585d5e0825ca8e80247c9d633078c",
         intel: "0c34cd401e73f396dad4aa18397a94a7b25ef0967f913d32019f473a8ac995ef"

  url "https://github.com/xcomart/rudbgen/releases/download/v#{version}/rudbgen-v#{version}-#{arch}-apple-darwin.tar.gz"
  name "rudbgen"
  desc "Source code generator that renders JDBC database metadata through templates"
  homepage "https://github.com/xcomart/rudbgen"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "rudbgen-v#{version}-#{arch}-apple-darwin/rudbgen.app"

  # The bundle is ad-hoc signed, not notarized, so Gatekeeper refuses the
  # quarantined copy Homebrew downloads. The README's manual fix, done here.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "-r", "com.apple.quarantine", "{{appdir}}/rudbgen.app"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/Library/Application Support/rudbgen",
    "~/Library/Caches/rudbgen",
    "~/Library/Preferences/com.aihouse.rudbgen.plist",
    "~/Library/Saved Application State/com.aihouse.rudbgen.savedState",
  ]
end
