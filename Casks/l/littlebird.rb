cask "littlebird" do
  arch arm: "arm64", intel: "x64"

  version "0.87.299"
  sha256 arm:   "967c980406d66a076e57a9c5e72a408f2b648cced9f0a8f19424f11b6b04ce74",
         intel: "5879261b79065f6150ac624f64fd6df3e5ec7b35becc5da8db1e2f328c2496a8"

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
