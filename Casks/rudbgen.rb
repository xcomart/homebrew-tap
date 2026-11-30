cask "rudbgen" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.10"
  sha256 arm:   "86babf3c4fbb8d56ca944c27869ceb75c94e2229679b9fe595bab6df1bb91baa",
         intel: "b086bf761e51159dfe353113496787bfc38141dce88b5af8a311eb761d83194d"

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
