cask "leapp" do
  arch arm: "-arm64"

  version "0.26.2"
  sha256 arm:   "414d2a2d736be26ad95e87922af0f1a006507073ccf9b2afe49ddcc8cd6a8a21",
         intel: "b7edc5cbaf589a3ed13344e92ac099880488181f42f9aaa9204a97988d4cfa4e"

  url "https://asset.noovolari.com/#{version}/Leapp-#{version}#{arch}.dmg"
  name "Leapp"
  desc "Cloud credentials manager"
  homepage "https://www.leapp.cloud/"

  livecheck do
    url "https://asset.noovolari.com/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Leapp.app"

  zap trash: [
    "~/.Leapp",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.leapp.app.sfl*",
    "~/Library/Application Support/Leapp",
    "~/Library/Logs/Leapp",
    "~/Library/Preferences/com.leapp.app.plist",
    "~/Library/Saved Application State/com.leapp.app.savedState",
  ]
end
