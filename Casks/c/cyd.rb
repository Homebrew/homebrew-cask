cask "cyd" do
  version "1.2.5"
  sha256 "9433c503dc29a75caa947c9e26122e83d3a67831305a962d9791d4e822e2708b"

  url "https://releases.lockdown.systems/cyd/prod/macos/universal/Cyd%20#{version}.dmg"
  name "Cyd"
  desc "Archive and delete your data on social media platforms"
  homepage "https://cyd.social/"

  livecheck do
    url "https://api.cyd.social/download?platform=macos"
    regex(/Cyd(?:%20|\s)v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :ventura

  app "Cyd.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/systems.lockdown.cyd.sfl*",
    "~/Library/Application Support/cyd",
    "~/Library/Preferences/systems.lockdown.cyd.plist",
  ]
end
