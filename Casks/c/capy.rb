cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "cdcdcd9f71ae10419d7929dc5ff592de8c6feb5e4a477939233daeeffbcf42d0",
         intel: "3e505c666050d0d7cca58c871f0444cab519b645e3e4188f08fc317f6544ae72"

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
