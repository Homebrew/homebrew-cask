cask "vcmi" do
  arch arm: "arm", intel: "intel"

  version "1.8.1"
  sha256 arm:   "0b8282d9f30898da68d402008ea5cfafd4d8c29c59e8e306022d51d6813d06d1",
         intel: "60c3ffbf8f404089598a153986f69e9bcf230c97fd3fbe1cff1db1342eccd9d4"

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
