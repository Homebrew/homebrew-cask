cask "thebrain" do
  arch arm: "arm64", intel: "x64"

  version "15.0.658"
  sha256 arm:   "001a9a22d2d94d7aa7e278ac460d9bbd90ada0930c31b7c115063fabad7a58c2",
         intel: "823e034cccda0ac5f311a06f1b00928147917fe6442c85e9a9fc5c5f463736b9"

  url "https://updater.thebrain.com/files/TheBrain-#{version}-#{arch}.dmg"
  name "TheBrain"
  desc "Mind mapping and personal knowledge base software"
  homepage "https://www.thebrain.com/"

  livecheck do
    url "https://salesapi.thebrain.com/?a=doDirectDownload&id=#{version.major}000"
    strategy :header_match
    regex(%r{TheBrain[._-]v?(\d+(?:\.\d+)+)-[^/]+\.}i)
  end

  depends_on :macos

  app "TheBrain #{version.major}.app"

  uninstall quit: "com.thebrain.dekutron"

  zap trash: [
    "~/Library/Application Scripts/com.thebrain.dekutron.QuickThoughtShare",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.thebrain.dekutron.sfl*",
    "~/Library/Caches/com.thebrain.TheBrain",
    "~/Library/Containers/com.thebrain.dekutron.QuickThoughtShare",
    "~/Library/HTTPStorages/com.thebrain.TheBrain",
    "~/Library/Preferences/com.thebrain.dekutron.plist",
    "~/Library/Preferences/com.thebrain.TheBrain.plist",
  ]
end
