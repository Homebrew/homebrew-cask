cask "oxideterm" do
  arch arm: "arm64", intel: "x64"
  cli_arch = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "2.5.6"
  sha256 arm:   "0096c84cba46979375bcd3c9f72dded0b89f91be8dc20fe6138c79a71f73b0c6",
         intel: "e3d0fe0cbd5110460150bf19ff6522e66529d2e0ed6c58a784f4f118eef14f96"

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
