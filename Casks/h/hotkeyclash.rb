cask "hotkeyclash" do
  version "0.9.7"
  sha256 "3311d8e33b973336421b2fd3b99510c6dedf6ccf5b8239955e78ab3837305b1d"

  url "https://github.com/Wunderlandmedia/HotkeyClash/releases/download/v#{version}/HotkeyClash-#{version}.dmg"
  name "HotkeyClash"
  desc "Keyboard shortcut conflict detector"
  homepage "https://hotkeyclash.com/"

  depends_on macos: :sonoma

  app "HotkeyClash.app"

  uninstall quit: "com.hotkeyclash.app"

  zap trash: "~/Library/Preferences/com.hotkeyclash.app.plist"
end
