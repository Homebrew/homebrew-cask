cask "touchdesigner" do
  arch arm: "arm64", intel: "intel"

  version "2025.33550"
  sha256 arm:   "239ebd201ac65622d49325424a7b0cdb47c3ff8258db79190ee2e0914e18e3cb",
         intel: "a5def6e73adb1fa22d61e6481b03f541087bfea575f4a0cc0ab12f5e95eb00b7"

  url "https://download.derivative.ca/TouchDesigner.#{version}.#{arch}.dmg"
  name "Derivative TouchDesigner"
  desc "Tool for creating dynamic digital art"
  homepage "https://derivative.ca/"

  livecheck do
    url "https://docs.derivative.ca/Release_Notes"
    regex(/Build\s+(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :ventura

  app "TouchDesigner.app"

  uninstall quit: "ca.derivative.TouchDesigner"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ca.derivative.touchdesigner.sfl*",
    "~/Library/Application Support/Derivative/TouchDesigner099",
    "~/Library/Saved Application State/ca.derivative.TouchDesigner.savedState",
  ]
end
