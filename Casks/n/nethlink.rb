cask "nethlink" do
  arch arm: "arm64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "4f1ac76b976ecd0c8856cd637e6dd4054baa50dbb4e7e0c606f1535c5a855afc",
         intel: "a50f8a463c9ccdf79c4107e181a531a327cd5dfcf7a2ff816504c50fe9d52bdb"

  url "https://github.com/NethServer/nethlink/releases/download/v#{version}/nethlink-#{version}-#{arch}.dmg"
  name "NethLink"
  desc "Link NethServer systems and provide remote access tools"
  homepage "https://github.com/NethServer/nethlink"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "NethLink.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.nethesis.nethlink.app.sfl*",
    "~/Library/Application Support/nethlink",
    "~/Library/Preferences/com.nethesis.nethlink.app.plist",
  ]
end
