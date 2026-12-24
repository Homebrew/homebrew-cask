cask "skyfall" do
  version "0.3.3"
  sha256 "a3697fa5bb663c50ae3ada7ec379f524fdc789a4dcccdbb0eff0af601b36a93f"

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
