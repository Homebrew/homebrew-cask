cask "skyfall" do
  version "0.4.0"
  sha256 "86c711351e495081d0a6989df37e1eed5b59de2937107b2b72e11f0a93a21dc0"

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
