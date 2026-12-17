cask "nani" do
  version "1.1.19"
  sha256 "f9a295269ac99d227d8e46d5a6851af2a9b0e18f811a1523665cc3cb62d6d454"

  url "https://nani-desktop.kiok.jp/artifacts/nani-#{version}.dmg"
  name "Nani Translate"
  desc "AI-powered translator"
  homepage "https://nani.now/"

  livecheck do
    url "https://nani-desktop.kiok.jp/artifacts/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Nani.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/jp.kiok.nani.sfl*",
    "~/Library/Application Support/Nani",
    "~/Library/Preferences/jp.kiok.nani.plist",
  ]
end
