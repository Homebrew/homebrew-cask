cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.6"
  sha256 arm:   "c0a14057e63142d9575e38ff72a6e19593dc14d9ec4ece026c28d03c492e1353",
         intel: "7ce06a480b9a3d1fb940b280706b82c54906b3044403eceb86c73d4af567fbbe"

  url "https://github.com/TeamWheelWizard/WheelWizard/releases/download/v#{version}/WheelWizard-macOS#{arch}.dmg"
  name "Wheel Wizard"
  desc "Mod manager for Mario Kart Wii and Retro Rewind"
  homepage "https://github.com/TeamWheelWizard/WheelWizard"

  depends_on macos: :monterey

  app "WheelWizard.app"

  zap trash: [
    "~/.net/WheelWizard",
    "~/Library/Preferences/ga.gabema.WheelWizard.plist",
  ]
end
