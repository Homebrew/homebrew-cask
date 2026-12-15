cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.12"
  sha256 arm:   "f081b934591221d3428178c3a0671ab78914c61fc8482be8c36300941d45cc23",
         intel: "2de062b5a45638f0bd26aed7d4b1619af1afb4cd33459f532e4d80ba18ffd7ec"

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
