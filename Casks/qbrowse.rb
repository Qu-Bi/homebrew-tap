cask "qbrowse" do
  arch arm: "arm64"

  version "1.7.0"
  sha256 "a373f6c2c901e0a36ef71941638cef4ccc93df294957c683680845f12fcbb548"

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
