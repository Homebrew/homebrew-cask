cask "littlebird" do
  arch arm: "arm64", intel: "x64"

  version "0.87.389"
  sha256 arm:   "7217b31ea228dc4fc2b4f8cd04853cfa407fb85fac27f0865088faa614f0680f",
         intel: "f9884a1da3a23bd0e043dbef927e56ca8581b767ee696fd99b9139f104f1849a"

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
