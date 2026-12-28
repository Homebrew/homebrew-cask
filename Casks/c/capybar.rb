cask "capybar" do
  version "0.11.2"
  sha256 "201f071fcb57ca0e3fc979e606a0e3d2ad7cfb291a1f283ca77dc8afa35960b9"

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
