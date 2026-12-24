cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.13.3"
  sha256 arm:   "cd385576a99ed2b3554d36f2ab3c17d9d2f9143fa4db6cb1ad2a662818eec5b7",
         intel: "ff04755f58d195f007bc56a13816817360d9f4133c40257c509270d0a3cf21d7"

  url "https://downloads.capy.ai/stable/Capy-#{version}-#{arch}.dmg"
  name "Capy"
  desc "Desktop app for coding agents"
  homepage "https://capy.ai/"

  livecheck do
    url "https://downloads.capy.ai/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capy.app"

  uninstall quit: "ai.capy.desktop"

  zap trash: [
    "~/Library/Application Support/Capy",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.capy.desktop.sfl*",
    "~/Library/Preferences/ai.capy.desktop.plist",
  ]
end
