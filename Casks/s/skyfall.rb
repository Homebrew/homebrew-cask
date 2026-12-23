cask "skyfall" do
  version "0.3.0"
  sha256 "0192417af9006637a7ab7da887a285d781efbff15d70869cd67b32cc05241b81"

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
