cask "dnclient-server" do
  version "1.1.0"
  sha256 "246bd821015e99389b7527fddbf98bcd8ac242770a4d9a9ef16daa98c0192753"

  url "https://dl.defined.net/stable/binaries/dnclient/v#{version}/macos/DNClient-Server.dmg"
  name "DNClient Server"
  desc "Peer-to-peer VPN client daemon for managed nebula networks"
  homepage "https://www.defined.net/"

  livecheck do
    url "https://api.defined.net/v1/downloads"
    strategy :json do |json|
      json.dig("data", "versionInfo", "latest", "dnclient")
    end
  end

  depends_on macos: :ventura

  binary "dnclient"

  zap trash: [
    "/etc/defined",
    "/Library/LaunchDaemons/dnclient.plist",
  ]
end
