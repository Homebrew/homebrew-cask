cask "oxideterm" do
  arch arm: "arm64", intel: "x64"
  cli_arch = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "2.5.4"
  sha256 arm:   "11ac3728680a90be2b7aa6155ea4687b35b66712cfc36859e11bfa488f71ff8c",
         intel: "c7a6101de91b6bb327771a3f22b6db1564e32dcce5a743f58d553b0935288eb3"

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
