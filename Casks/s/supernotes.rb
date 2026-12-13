cask "supernotes" do
  arch arm: "-arm64"

  version "3.3.0"
  sha256 arm:   "c7d35034c05bccecb42bfba96374496a3ec844fe82dc140cffafcaea7d07ea4b",
         intel: "4a62d1f439534cfd6f99329a91581f86a69d22c114304811cc42040246ae61e3"

  url "https://download.supernotes.app/Supernotes-#{version}#{arch}.dmg"
  name "Supernotes"
  desc "Collaborative note-taking app"
  homepage "https://supernotes.app/"

  livecheck do
    url "https://api.supernotes.app/v1"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Supernotes.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.supernotes.supernotesdesktop.sfl*",
    "~/Library/Application Support/Supernotes",
    "~/Library/Logs/Supernotes",
    "~/Library/Preferences/app.supernotes.SupernotesDesktop.plist",
    "~/Library/Saved Application State/app.supernotes.SupernotesDesktop.savedState",
  ]
end
