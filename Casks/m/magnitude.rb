cask "magnitude" do
  arch arm: "arm64", intel: "x64"

  version "0.3.49"
  sha256 arm:   "fe42f1237e2e05972f90c24f7433456d10747cfe92c59532bd01f462130e6f0e",
         intel: "5418918e1176c4fe40c991804d10f1d40c5da05daf41946452ddc05817b0c02f"

  url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%40#{version}/magnitude-desktop-darwin-#{arch}.dmg"
  name "Magnitude"
  desc "AI inference engine"
  homepage "https://magnitude.dev/"

  livecheck do
    url :url
    regex(%r{^@magnitudedev/cli@v?(\d+(?:\.\d+)+)$}i)
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Magnitude.app"
  binary "#{appdir}/Magnitude.app/Contents/Resources/magnitude"

  uninstall quit: "dev.magnitude.desktop"

  zap trash: [
    "~/.magnitude",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.magnitude.desktop.sfl*",
    "~/Library/Application Support/Magnitude",
    "~/Library/Caches/dev.magnitude.desktop",
    "~/Library/Preferences/dev.magnitude.desktop.plist",
    "~/Library/Saved Application State/dev.magnitude.desktop.savedState",
  ]
end
