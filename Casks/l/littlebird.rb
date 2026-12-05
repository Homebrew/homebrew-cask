cask "littlebird" do
  arch arm: "arm64", intel: "x64"

  version "0.87.223"
  sha256 arm:   "228ae520abda9c12baedae224fb6db2e31c0de70cf771b65f061e5fdda77764f",
         intel: "6f3c965d3f27a545802d83055c095ecad60542703f83b3d36d28c1380a479d5c"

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
