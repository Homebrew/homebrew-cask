cask "littlebird" do
  arch arm: "arm64", intel: "x64"

  version "0.87.312"
  sha256 arm:   "9ad1e3d3e7c2d4df95af2d5ce3b3def11a405c9c7a23598df76b35d124b8dd4b",
         intel: "5a524883d8eebde140e7d5f5ccbfc381c0e8f7f7c6a8ed33c675ff1aa81643e9"

  url "https://downloads.littlebird.ai/#{arch}/Littlebird-Mac-#{arch}-#{version}-Installer.dmg"
  name "Littlebird"
  desc "AI assistant that captures meetings and work context"
  homepage "https://littlebird.ai/"

  livecheck do
    url "https://downloads.littlebird.ai/arm64/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Littlebird.app"

  uninstall launchctl: "com.genos.littlebird.ShipIt",
            quit:      "com.genos.littlebird"

  zap trash: [
        "~/Library/Application Support/@littlebird",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.genos.littlebird.sfl*",
        "~/Library/Application Support/com.genos.contextkit-cli",
        "~/Library/Application Support/CrashReporter/Littlebird_*.plist",
        "~/Library/Application Support/Littlebird",
        "~/Library/Caches/com.genos.contextkit-cli",
        "~/Library/HTTPStorages/com.genos.contextkit-cli",
        "~/Library/HTTPStorages/com.genos.littlebird",
        "~/Library/Logs/@littlebird",
        "~/Library/Logs/Littlebird",
        "~/Library/Preferences/ByHost/com.genos.littlebird.ShipIt.*.plist",
        "~/Library/Preferences/com.genos.littlebird.plist",
      ],
      rmdir: "~/.littlebird"
end
