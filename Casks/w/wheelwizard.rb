cask "wheelwizard" do
  arch arm: "arm64", intel: "intel"

  version "2.6.17"
  sha256 arm:   "914eab6c15fcd902a0f985405bba33f2eb6d654d605e15e92e17437a1cac4790",
         intel: "21d08b905a07a37f522c31e756fdb63092a296236f85ebaafbf3b4b51c92295e"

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
