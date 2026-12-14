cask "biscotti" do
  version "1.2.0"
  sha256 "e943d744b9b29f3c3656b9676823dee92fa40a59f1dcd5e6c47c3fa4b931a5e0"

  url "https://github.com/scosman/Biscotti/releases/download/v#{version}/Biscotti.dmg"
  name "Biscotti"
  desc "Private meeting transcription"
  homepage "https://biscottiapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Biscotti.app"

  uninstall quit: "net.scosman.biscotti"

  zap trash: [
    "~/Library/Application Support/Biscotti",
    "~/Library/Preferences/net.scosman.biscotti.plist",
  ]
end
