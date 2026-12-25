cask "rudbgen" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.12"
  sha256 arm:   "611301df7d15fb679e3ad5427fe00902b54d8a2da32f2def6a129e1dbeb2932f",
         intel: "0aa886772490cd832ce80505ba8e1f0fa69cbeb0bcc54ab45f9333c2c099929c"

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
