cask "oxideterm" do
  arch arm: "arm64", intel: "x64"
  cli_arch = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "2.5.5"
  sha256 arm:   "6661f86668a5625b771c33a35c85f08f723fa7ed1ffb4bc4e36146d97d929cdf",
         intel: "7c3a9ede7d869e6e44a2d8940cf1de4a37e98767c67d9b26075032ce06246382"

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
