cask "pangolin" do
  version "0.16.2"
  sha256 "a1810e603a87daed960dcc5a1ddeee6385b5b7b7f0bab8474e2a36ffa01088c7"

  url "https://pangolin.net/api/downloads/proxy?url=https%3A%2F%2Fgithub.com%2Ffosrl%2Fapple%2Freleases%2Fdownload%2Fmac-#{version}%2FPangolin_Installer_#{version}.dmg"
  name "Pangolin"
  desc "Identity-aware VPN and proxy for remote access"
  homepage "https://pangolin.net/"

  livecheck do
    url "https://static.pangolin.net/mac-client/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pangolin.app"

  zap trash: [
    "~/Library/Application Support/Pangolin",
    "~/Library/Logs/Pangolin",
    "~/Library/Preferences/net.pangolin.Pangolin.plist",
  ]
end
