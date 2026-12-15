cask "qlab" do
  version "5.6.6"
  sha256 "9fd6bf4696b840755fe12a7e6da93820fc451f5a5eaf2e1f6c03a93cc77b4f03"

  url "https://qlab.app/downloads/archive/QLab-#{version}.zip"
  name "QLab"
  desc "Sound, video and lighting control"
  homepage "https://qlab.app/"

  livecheck do
    url "https://qlab.app/appcast/v#{version.major}/"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "QLab.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.figure53.qlab.#{version.major}.sfl*",
    "~/Library/Application Support/QLab",
    "~/Library/Caches/com.figure53.QLab.#{version.major}",
    "~/Library/HTTPStorages/com.figure53.QLab.#{version.major}",
    "~/Library/Preferences/com.figure53.QLab.#{version.major}.plist",
    "~/Library/Saved Application State/com.figure53.QLab.#{version.major}.savedState",
  ]
end
