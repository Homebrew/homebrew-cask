cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.5"
  sha256 arm:   "bb157e0318645c97f791362593114c56752bfe11ca19aeaeca9b5a3edb2a9117",
         intel: "e2269b188e2d163855e0e068d395560a62e750a8a58bb01e2de079929f8f7e1a"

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
