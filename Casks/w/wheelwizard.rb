cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.8"
  sha256 arm:   "5108cd7c73f1a3989e44aab4de294f5fd5df00cc2a8669a21c8b53428d40f736",
         intel: "d86bae1af80b5dff51344a9bc321bd08423ad8fd35e29d025ea3628707dbb89d"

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
