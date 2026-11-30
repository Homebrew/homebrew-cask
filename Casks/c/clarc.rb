cask "clarc" do
  version "1.5.0"
  sha256 "22b69db8b20fa09c1790272aa488f0252e2a8c96f28791052375ca65aec25915"

  url "https://github.com/ttnear/Clarc/releases/download/v#{version}/Clarc-#{version}.zip"
  name "Clarc"
  desc "Desktop client for Claude Code"
  homepage "https://github.com/ttnear/Clarc"

  auto_updates true
  depends_on macos: :sequoia

  app "Clarc.app"

  uninstall quit: "com.idealapp.Clarc"

  zap trash: [
        "~/Library/Caches/com.idealapp.Clarc",
        "~/Library/HTTPStorages/com.idealapp.Clarc",
        "~/Library/Preferences/com.idealapp.Clarc.plist",
        "~/Library/WebKit/com.idealapp.Clarc",
      ],
      rmdir: "~/Library/Application Support/Clarc"
end
