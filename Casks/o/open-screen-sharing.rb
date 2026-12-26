cask "open-screen-sharing" do
  version "1.1.1"
  sha256 "1d9b8ff7d5bccce943cfc47e85b60e37cdecde70174789c652bd2846ed7a7915"

  url "https://github.com/nekohasekai/open-screen-sharing/releases/download/v#{version}/OpenScreenSharing.pkg"
  name "Open Screen Sharing"
  desc "Remote desktop client for VNC and RDP"
  homepage "https://github.com/nekohasekai/open-screen-sharing"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  pkg "OpenScreenSharing.pkg"

  uninstall quit:    "io.nekohasekai.screensharing",
            pkgutil: "io.nekohasekai.screensharing"

  zap trash: [
    "~/Library/Caches/io.nekohasekai.screensharing",
    "~/Library/Group Containers/P8XK3KHB48.io.nekohasekai.screensharing",
    "~/Library/HTTPStorages/io.nekohasekai.screensharing",
    "~/Library/Preferences/io.nekohasekai.screensharing.plist",
  ]
end
