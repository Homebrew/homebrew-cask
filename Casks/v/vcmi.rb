cask "vcmi" do
  arch arm: "arm", intel: "intel"

  version "1.8.0"
  sha256 arm:   "48013b310a6c20d92fb7f0880ec793db8b0eb85faf60998758ac34c4090d4f46",
         intel: "b5d2226ff71a1a25c25fac1a035b3dddc85a007ececd6211a7082f9dd9e8e911"

  url "https://github.com/vcmi/vcmi/releases/download/#{version}/VCMI-macOS-#{arch}.dmg"
  name "VCMI"
  desc "Open-source engine for Heroes of Might & Magic III"
  homepage "https://vcmi.eu/"

  depends_on :macos

  app "VCMI.app"

  zap trash: [
    "~/Library/Application Support/vcmi",
    "~/Library/Logs/vcmi",
    "~/Library/Preferences/eu.vcmi.vcmi.plist",
    "~/Library/Saved Application State/eu.vcmi.vcmi.savedState",
  ]
end
