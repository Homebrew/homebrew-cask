cask "touchdesigner" do
  arch arm: "arm64", intel: "intel"

  version "2025.33500"
  sha256 arm:   "46535bcc7f0ca7edec1f191a6593b02d446744fb7c7c83664275b1836a469cdb",
         intel: "0fb0bb9805a91571fac680f8ce3181a63bd57c227a40bb222014de56936f7bb2"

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
