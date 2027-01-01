cask "versions" do
  version "3.0.6,3016"
  sha256 "033710a154f5b3031ff492ba3e0d382b6628e002fef7d588a120413e5a390574"

  url "https://updates.versionsapp.com/v#{version.major}/prod/Versions-#{version.csv.first}-#{version.csv.second}.zip"
  name "Versions"
  desc "Subversion client"
  homepage "https://versionsapp.com/"

  livecheck do
    url "https://updates.versionsapp.com/v#{version.major}/prod/appcast"
    strategy :sparkle
  end

  depends_on macos: :sonoma

  app "Versions.app"

  zap trash: [
    "~/Library/Application Scripts/4G35KLFD64.com.versionsapp.shared",
    "~/Library/Application Scripts/com.versionsapp.v#{version.major}.finder",
    "~/Library/Application Support/com.versionsapp.v#{version.major}",
    "~/Library/Application Support/Versions",
    "~/Library/Caches/com.versionsapp.v#{version.major}",
    "~/Library/Containers/com.versionsapp.v#{version.major}.finder",
    "~/Library/Group Containers/4G35KLFD64.com.versionsapp.shared",
    "~/Library/HTTPStorages/com.versionsapp.v#{version.major}",
    "~/Library/Preferences/com.versionsapp.v#{version.major}.plist",
    "~/Library/WebKit/com.versionsapp.v#{version.major}",
  ]
end
