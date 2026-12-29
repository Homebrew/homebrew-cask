cask "skyfall" do
  version "0.4.1"
  sha256 "6125bf4cd6df2ffc12a2102ab62eed72a4dccbd818796a1d09a0e91a885b05d9"

  url "https://github.com/PycKamil/skyfall/releases/download/v#{version}/Skyfall-#{version}.dmg"
  name "Skyfall"
  desc "Computer-use agent that runs on local models"
  homepage "https://skyfallmac.github.io/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Skyfall.app"

  uninstall quit: "io.github.pyckamil.skyfall"

  zap trash: [
    "~/Library/Application Support/Skyfall",
    "~/Library/Caches/io.github.pyckamil.skyfall",
    "~/Library/Caches/Skyfall",
    "~/Library/HTTPStorages/io.github.pyckamil.skyfall",
    "~/Library/Preferences/io.github.pyckamil.skyfall.plist",
  ]
end
