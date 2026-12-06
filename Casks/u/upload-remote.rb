cask "upload-remote" do
  version "2.0.4"
  sha256 "b9aa2ec782fab247caaf2a4c61df0b196fdec7c7ed4ecf7de7644eb78ac98f7e"

  url "https://www.ntwind.com/files/UploadRemote_#{version}-mac.dmg"
  name "Upload Remote"
  desc "Transfer files between devices over a local network"
  homepage "https://www.ntwind.com/remote/upload.html"

  livecheck do
    url "https://www.ntwind.com/download/UploadRemote_latest-mac.dmg"
    strategy :header_match
    regex(/UploadRemote[._-]v?(\d+(?:\.\d+)+)[._-]mac\.dmg/i)
  end

  depends_on :macos

  app "Upload Remote.app"

  uninstall quit: "com.ntwind.remote.upload"

  zap trash: [
    "~/Library/Application Scripts/com.ntwind.remote.upload",
    "~/Library/Application Scripts/com.ntwind.remote.upload-LaunchAtLoginHelper",
    "~/Library/Containers/com.ntwind.remote.upload",
    "~/Library/Containers/com.ntwind.remote.upload-LaunchAtLoginHelper",
  ]
end
