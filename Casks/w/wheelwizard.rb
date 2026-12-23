cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.13"
  sha256 arm:   "afb1b1b291ae461732daa9b92d6a6f161389f8c91928e987f9541b3d05ebc52f",
         intel: "70c22ec4cbc7db38a21ec60e5d41d4d6003d1a3502a05a4ca7e23c8b878d3c51"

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
