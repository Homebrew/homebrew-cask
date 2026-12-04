cask "ruswitcher" do
  version "3.5.1"
  sha256 "9803286ef6caa92811441372a1fe74b45e916caa3edb42c8540308146364c350"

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
