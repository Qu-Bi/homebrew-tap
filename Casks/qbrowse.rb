cask "qbrowse" do
  arch arm: "arm64"

  version "1.6.7"
  sha256 "52c2d6b8e3ad8ecf64393c6d2c8bef1dede7cf39ed4f507cac9e177dae39c5a5"

  url "https://github.com/Qu-Bi/QBrowse/releases/download/v#{version}/QBrowse-#{version}-#{arch}.dmg"
  name "QBrowse"
  desc "Privacy-first desktop browser powered by an in-process Rust core"
  homepage "https://github.com/Qu-Bi/QBrowse"

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "QBrowse.app"

  caveats <<~EOS
    QBrowse macOS builds are currently ad-hoc signed. If installed without
    --no-quarantine and macOS Gatekeeper blocks launch, run:
      xattr -cr /Applications/QBrowse.app
  EOS

  zap trash: [
    "~/Library/Application Support/QBrowse",
    "~/Library/Caches/com.qbrowse.app",
    "~/Library/Preferences/com.qbrowse.app.plist",
    "~/Library/Preferences/QBrowse",
    "~/Library/Saved Application State/com.qbrowse.app.savedState",
  ]
end
