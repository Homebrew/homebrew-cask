cask "airlane" do
  version "1.0.13-beta"
  sha256 "6bbe05956d8ee67a1aa2c35f455bc8792b71da80827e7112dd4da4f290aaec95"

  release_version = version.split("-").first
  url "https://github.com/MirrorGroup/AirLane-releases/releases/download/v#{version}/Airlane_#{release_version}_universal.dmg"
  name "AirLane"
  desc "Network proxy and traffic routing client built on sing-box"
  homepage "https://www.airlane.cloud/"

  # Upstream mixes platform-specific pre-release tags with universal desktop
  # releases, and currently publishes desktop releases with a `-beta` tag
  # suffix without marking them as pre-releases.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:[._-]beta)?)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "Airlane.app"

  uninstall launchctl: "cloud.airlane.coredaemon",
            quit:      "cloud.airlane.desktop"

  zap trash: [
    "~/Library/Application Support/cloud.airlane.desktop",
    "~/Library/Caches/cloud.airlane.desktop",
    "~/Library/Preferences/cloud.airlane.desktop.plist",
    "~/Library/WebKit/cloud.airlane.desktop",
  ]
end
