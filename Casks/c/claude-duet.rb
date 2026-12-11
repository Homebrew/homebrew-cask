cask "claude-duet" do
  version "1.261210,48630813139"
  sha256 "6127170582f70fc3125b9d143e718ce71620847eaf05429216fcf2c066f2f4c3"

  url "https://downloads.claude.ai/claude-duet/mac/builds/#{version.csv.second}/AiboMac-#{version.csv.first}.zip"
  name "Claude Duet"
  desc "AI agent that monitors connected apps and runs delegated tasks"
  homepage "https://claude.com/download"

  livecheck do
    url "https://downloads.claude.ai/claude-duet/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Aibo.app", target: "Claude Duet.app"

  uninstall quit: "com.anthropic.aibo.macOS"

  zap trash: [
    "~/Library/Application Scripts/com.anthropic.aibo.macOS.widget",
    "~/Library/Application Scripts/Q6L2SF6YDW.com.anthropic.aibo.macOS.v2",
    "~/Library/Caches/com.anthropic.aibo.macOS",
    "~/Library/Containers/com.anthropic.aibo.macOS.widget",
    "~/Library/Group Containers/Q6L2SF6YDW.com.anthropic.aibo.macOS.v2",
    "~/Library/HTTPStorages/com.anthropic.aibo.macOS",
    "~/Library/Preferences/com.anthropic.aibo.macOS.plist",
  ]
end
