cask "routine" do
  arch arm: "-arm64"

  version "3.2.1"
  sha256 arm:   "d6db242cfb129a766714b613322d3daabc6a8f2d0f95f6a5d5b011cf4ab0b064",
         intel: "0f8ff0e0ed9ad42186f53ff77aa22377f7a57ac5d56b2f91f00a91c97c6b4125"

  url "https://releases.routine.co/routine/osx#{arch}/Routine-#{version}.zip"
  name "Routine"
  desc "Calendar for productive people"
  homepage "https://www.routine.co/"

  livecheck do
    url "https://releases.routine.co/routine/osx#{arch}/stable.json"
    strategy :json do |json|
      json["currentRelease"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Routine.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.routine.desktop.sfl*",
    "~/Library/Application Support/Routine",
    "~/Library/Caches/co.routine.desktop",
    "~/Library/Caches/co.routine.desktop.ShipIt",
    "~/Library/HTTPStorages/co.routine.desktop",
    "~/Library/HTTPStorages/co.routine.desktop.binarycookies",
    "~/Library/Preferences/ByHost/co.routine.desktop.ShipIt.*.plist",
    "~/Library/Preferences/co.routine.desktop.plist",
    "~/Library/Saved Application State/co.routine.desktop.savedState",
    "~/Library/Saved Application State/Routine.savedState",
  ]
end
