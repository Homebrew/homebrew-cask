cask "pairview" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "e15a888fe2ebb7b1c3e005c3039a8f304d0c388fc895811cfd894c9af87bafac",
         intel: "225fc11f7937dcb4922a7b72b2710f47b906c3d0532ae0ab72e4f969e620b82b"

  url "https://github.com/LittleWhole/pairview/releases/download/v#{version}/Pairview-#{version}-mac-#{arch}.zip"
  name "Pairview"
  desc "Local-first RAW, JPEG, and general image viewer"
  homepage "https://github.com/LittleWhole/pairview"

  app "Pairview.app"

  caveats "Pairview is currently unsigned and not notarized."

  zap trash: [
    "~/Library/Application Support/pairview",
    "~/Library/Preferences/app.pairview.desktop.plist",
  ]
end
