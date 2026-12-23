cask "network-share-mounter" do
  version "4.2.2"
  sha256 "43fe3dd2e8581277f06c0f9831209c3dc30124328ebc6cbab3a27679facd9a7a"

  url "https://gitlab.rrze.fau.de/api/v4/projects/506/packages/generic/networksharemounter/release-#{version}/NetworkShareMounter-#{version}.dmg"
  name "Network Share Mounter"
  desc "Automatically mounts SMB, AFP, and WebDAV network shares"
  homepage "https://www.nsm.faumac.rrze.de/"

  livecheck do
    url "https://faumac.rrze.fau.de/nsm-appcast"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Network Share Mounter.app"

  zap trash: [
    "~/Library/Caches/de.fau.rrze.NetworkShareMounter",
    "~/Library/HTTPStorages/de.fau.rrze.NetworkShareMounter",
    "~/Library/Preferences/de.fau.rrze.NetworkShareMounter.doge.state.plist",
    "~/Library/Preferences/de.fau.rrze.NetworkShareMounter.plist",
  ]
end
