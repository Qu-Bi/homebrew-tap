cask "qbrowse" do
  arch arm: "arm64"

  version "1.7.0"
  sha256 "0052a8847443122f7ebcb454c6c402c9bdc3fa25a7a975b8dec47a967e577e2a"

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
