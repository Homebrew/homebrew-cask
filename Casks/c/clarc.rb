cask "clarc" do
  version "2.1.0"
  sha256 "8dfcc3bc04807ad421a79387bf75835b03a89b2e627f54fd3342f9212625ecab"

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
