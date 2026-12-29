cask "capybar" do
  version "0.13.0"
  sha256 "0d8f6f3171a66f53f4c300e49849736ed5dedddeb2ea30201212b8ecf6441e63"

  url "https://github.com/stepn1k/CapyBar/releases/download/v#{version}/CapyBar.zip"
  name "CapyBar"
  desc "Menu bar manager"
  homepage "https://github.com/stepn1k/CapyBar"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "CapyBar.app"

  uninstall quit: "app.capybar.CapyBar"

  zap trash: "~/Library/Preferences/app.capybar.CapyBar.plist"
end
