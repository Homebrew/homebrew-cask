cask "oxideterm" do
  arch arm: "arm64", intel: "x64"
  cli_arch = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "2.5.0"
  sha256 arm:   "88cf1b2f1bebf1cc5f801ff18e413226db03125f82b1805da44ffe9a176ec67f",
         intel: "06bc39d19548f7e2cc53572f80c75046d3f5234a089a577c535ffecab713619b"

  url "https://github.com/AnalyseDeCircuit/oxideterm/releases/download/v#{version}/OxideTerm_#{version}_macos_#{arch}.dmg"
  name "OxideTerm"
  desc "SSH client and terminal emulator"
  homepage "https://oxideterm.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "OxideTerm.app"
  binary "#{appdir}/OxideTerm.app/Contents/Resources/cli-bin/#{cli_arch}-apple-darwin/oxideterm"

  zap trash: [
    "~/Library/Application Support/com.oxideterm.app",
    "~/Library/Caches/com.oxideterm.app",
    "~/Library/HTTPStorages/com.oxideterm.app",
    "~/Library/Logs/com.oxideterm.app",
    "~/Library/Preferences/com.oxideterm.app.plist",
    "~/Library/Saved Application State/com.oxideterm.app.savedState",
  ]
end
