cask "gather" do
  arch arm: "-arm64"

  version "1.44.2"
  sha256 arm:   "b6418847fe6f7daeded513af704c53dc0f067d52662fac87843f0982b288c3b3",
         intel: "4a0508a548f47d63e5d0b1a5698e6517603d50d1f75ee9eec6cdaa38320cefa0"

  url "https://github.com/gathertown/gather-town-desktop-releases/releases/download/v#{version}/Gather-#{version}#{arch}-mac.zip"
  name "Gather Town"
  desc "Virtual video-calling space"
  homepage "https://gather.town/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Gather.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.gather.gather.sfl*",
    "~/Library/Application Support/Gather",
    "~/Library/Logs/Gather",
    "~/Library/Preferences/com.gather.Gather.plist",
    "~/Library/Saved Application State/com.gather.Gather.savedState",
  ]
end
