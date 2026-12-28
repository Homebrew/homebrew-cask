cask "capybar" do
  version "0.12.0"
  sha256 "df1a706f87129f6a7575ac616e7753b83a948a32b7d9b8d9820e025ac8dd35a9"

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
