cask "universal-media-server" do
  arch arm: "arm", intel: "x86_64"

  version "15.10.0"
  sha256 arm:   "2e4ec66cff2fe49fa608a0b6b3bc8b4683ac4fb5ea247b657c599cea8fb73839",
         intel: "4d730b05d74edb03b7aacf1db7987d21f506406ec3ba0d5ecd90a59409b88a07"

  url "https://github.com/UniversalMediaServer/UniversalMediaServer/releases/download/#{version}/UMS-macOS-#{version}-#{arch}.dmg"
  name "Universal Media Server"
  desc "Media server supporting DLNA, UPnP and HTTP(S)"
  homepage "https://www.universalmediaserver.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Universal Media Server.app"

  zap trash: [
    "~/Library/Application Support/UMS",
    "~/Library/Preferences/net.pms.PMS.plist",
  ]
end
