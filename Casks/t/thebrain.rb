cask "thebrain" do
  arch arm: "arm64", intel: "x64"

  version "15.0.667"
  sha256 arm:   "e455c26c6c91daf161db175e6f74110d7e39450d36ebef1474ef1317d668547b",
         intel: "3f234681609cb4ee83e1b7a6009f01b3091e9ed9e1e5b5e1017cc6939531ff12"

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
