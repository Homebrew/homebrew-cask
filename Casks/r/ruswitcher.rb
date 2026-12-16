cask "ruswitcher" do
  version "3.6.0"
  sha256 "deffbf8360bd6de01cfa4c8339f267dcabbae40b25c2567d1f9105ee60fea803"

  url "https://github.com/rashn/RuSwitcher/releases/download/v#{version}/RuSwitcher-#{version}.dmg"
  name "RuSwitcher"
  desc "Keyboard layout switcher"
  homepage "https://github.com/rashn/RuSwitcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "RuSwitcher.app"

  zap trash: [
    "~/Library/Caches/com.ruswitcher.app",
    "~/Library/HTTPStorages/com.ruswitcher.app",
    "~/Library/Logs/RuSwitcher",
    "~/Library/Preferences/com.ruswitcher.app.plist",
  ]
end
