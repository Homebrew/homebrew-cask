cask "claude-duet" do
  version "1.261214,49342473545"
  sha256 "f1c0b646f59d148368f2f4eae632eccf6b278736de4226cffce314598a3a38cd"

  url "https://downloads.claude.ai/claude-duet/mac/builds/#{version.csv.second}/AiboMac-#{version.csv.first}.zip"
  name "Claude Duet"
  desc "Anthropic's AI agent desktop app"
  homepage "https://claude.com/product/claude-duet"

  livecheck do
    url "https://downloads.claude.ai/claude-duet/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  # Renamed for consistency: app name is different in Finder than in a shell.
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
