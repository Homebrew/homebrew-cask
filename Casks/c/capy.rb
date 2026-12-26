cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.14.0"
  sha256 arm:   "3586c6b94ca4176a966ed4cc3f289271f5a2eb0dabe04819f8db586e8428c043",
         intel: "a60a039cf19491ef213aefa1a30786d15b0eae0ce292eb0422beba80fe8cabd5"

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
