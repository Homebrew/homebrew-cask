cask "wondershare-uniconverter" do
  arch arm: "_arm"

  version "18.0.10"
  sha256 arm:   "f4c985ba41b0f4c22ecd84ea7721d78a7fb0829a91a52d298884114b5bfc518b",
         intel: "b1de05d11804c1e96b8808e6f4a802e9cf20ee9fd3d5fb723ffb38d81e2f0894"

  url "https://download.wondershare.com/cbs_down/uniconverter-mac#{arch}_#{version}_full14207.zip"
  name "UniConverter"
  desc "Video editing software"
  homepage "https://videoconverter.wondershare.com/"

  livecheck do
    url "https://crm.wondershare.com/api/v1/support/14207/release-versions"
    strategy :json do |json|
      json["data"]&.map { |release| release["version_name"] }
    end
  end

  depends_on :macos

  app "Wondershare UniConverter #{version.major}.app"

  uninstall quit: [
    "com.google.Chrome",
    "com.Wondershare.UniConverter#{version.major}",
  ]

  zap trash: [
    "/Users/Shared/.Wondershare*.dat",
    "~/Library/Application Support/com.Wondershare.UniConverter#{version.major}",
    "~/Library/Application Support/Wondershare UniConverter #{version.major}",
    "~/Library/Application Support/wondershare",
    "~/Library/Caches/com.Wondershare.UniConverter#{version.major}",
    "~/Library/HTTPStorages/com.Wondershare.UniConverter#{version.major}",
    "~/Library/Logs/com.Wondershare.UniConverter#{version.major}",
    "~/Library/Logs/Wondershare",
    "~/Library/Preferences/com.wondershare.helper_compact.plist",
    "~/Library/Preferences/com.Wondershare.UniConverter#{version.major}.plist",
    "~/Library/Saved Application State/com.Wondershare.UniConverter#{version.major}.savedState",
    "~/Library/WebKit/com.Wondershare.UniConverter#{version.major}",
    "~/Movies/Wondershare UniConverter#{version.major}",
    "~/Pictures/Wondershare UniConverter#{version.major}",
  ]
end
