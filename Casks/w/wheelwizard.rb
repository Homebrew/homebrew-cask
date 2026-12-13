cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.9"
  sha256 arm:   "585a95c6e1b628649411a8f4a0fa42395a0a19975b5c256adc9c07af329d92f7",
         intel: "00f4e44ab3d87e6ee56d7cc08d2ce54240f327c85deb11d721b461715bc7eb4e"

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
