cask "routine" do
  arch arm: "-arm64"

  version "3.2.0"
  sha256 arm:   "6b83b7a255e6255a02b2b86fd862ba2ceceb00da3a5357a72a391a10226e60f4",
         intel: "aaaa58bbc574ca2aa11afe75c3e4d986acc2bb263ec0e5b1faa39059d9e0675c"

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
