cask "bambu-connect" do
  arch arm: "arm64", intel: "x64"

  version "2.7.1-beta.12"
  sha256 arm:   "159c2bf702ef28efb09e3d63f404864e3b7ceed44f425d41cd0bb6f360871425",
         intel: "92a2aba7c86b43777269bd01712282c9086242be5bbf17b8bd1e5991d361ea53"

  url "https://public-cdn.bblmw.com/upgrade/bambu-connect/updates/versions/#{version}/bambu-connect-v#{version}-darwin-#{arch}.dmg"
  name "Bambu Connect"
  desc "Tool for linking with Bambu Lab 3D printers"
  homepage "https://wiki.bambulab.com/en/software/bambu-connect"

  livecheck do
    url "https://public-cdn.bblmw.com/upgrade/bambu-connect/updates/beta-mac.yml?noCache=#{Time.now.to_i}"
    strategy :electron_builder
  end

  depends_on macos: :monterey

  app "Bambu Connect.app"

  zap trash: [
    "~/Library/Application Support/Bambu Connect",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.bambulab.bambu-connect.sfl*",
    "~/Library/Preferences/com.bambulab.bambu-connect.plist",
    "~/Library/Saved Application State/com.bambulab.bambu-connect.savedState",
  ]
end
