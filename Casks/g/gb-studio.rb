cask "gb-studio" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.3.3"
  sha256 arm:   "b907582e3f68bfe64f98683b0d81af616b80e805087b01c77c16420240fa5d79",
         intel: "16787630a4a2b801217a1400d160cf2593b3cf9aa85ebe30718be446678421de"

  url "https://github.com/chrismaltby/gb-studio/releases/download/v#{version}/gb-studio-mac-#{arch}.zip"
  name "GB Studio"
  desc "Drag and drop retro game creator"
  homepage "https://www.gbstudio.dev/"

  depends_on :macos

  app "GB Studio.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.gbstudio.gbstudio.sfl*",
    "~/Library/Application Support/GB Studio",
    "~/Library/Preferences/dev.gbstudio.gbstudio.plist",
    "~/Library/Saved Application State/dev.gbstudio.gbstudio.savedState",
  ]
end
