cask "oxideterm" do
  arch arm: "arm64", intel: "x64"
  cli_arch = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "2.6.0"
  sha256 arm:   "fba1c6e75a9784caf83fb8b7d91b111c88b16f6363b08eef023e06856807aec1",
         intel: "e410062f782064cf960dc42816d88bf9b6128600d87df410042333887f14e401"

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
