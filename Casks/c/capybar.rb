cask "capybar" do
  version "0.11.1"
  sha256 "6f7cd023201e997895c7cb4ec303ddc218e44182cc243045c0ff148fd1023ae9"

  url "https://github.com/stepn1k/CapyBar/releases/download/v#{version}/CapyBar.zip"
  name "CapyBar"
  desc "Menu bar manager"
  homepage "https://github.com/stepn1k/CapyBar"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  # CapyBar only works from /Applications and moves itself there on first launch.
  app "CapyBar.app", target: "/Applications/CapyBar.app"

  uninstall quit: "app.capybar.CapyBar"

  zap trash: "~/Library/Preferences/app.capybar.CapyBar.plist"
end
