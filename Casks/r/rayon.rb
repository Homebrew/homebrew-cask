cask "rayon" do
  arch arm: "arm64", intel: "x64"

  version "2.18.0"
  sha256 arm:   "51118eec8d5d7994f9a466e177c5d8b5bc4e6c00a59fbd128e0b279de8f58e11",
         intel: "ba428f2d18617690fea30d1c4ba9e807a4fbb12ac15f9c5ced94ccd554cb478d"

  url "https://rayon-electron.s3.eu-west-3.amazonaws.com/rayon-electron/rayon-electron/rayon-electron-#{version}-#{arch}.dmg"
  name "Rayon"
  desc "AI-powered drawing for interior designers and architects"
  homepage "https://www.rayon.design/download"

  livecheck do
    url "https://rayon-electron.s3.eu-west-3.amazonaws.com/rayon-electron/rayon-electron/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Rayon.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.rayon.sfl*",
    "~/Library/Application Support/Rayon",
    "~/Library/Preferences/com.electron.rayon.plist",
  ]
end
