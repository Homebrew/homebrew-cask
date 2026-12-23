cask "elektron-overbridge" do
  version "2.26.10"
  sha256 "e883e6f4549787faec5f6771aa45a811a84d1e873f9e6a4c5fc90af31b1f4629"

  url "https://downloads.aws.elektron.se/release/38dfdfca-0e9c-5c15-a352-4b8b8b38c55a/Elektron_Overbridge_#{version}.dmg"
  name "Overbridge"
  desc "Integrate Elektron hardware into music software"
  homepage "https://www.elektron.se/overbridge"

  # The upstream download page links to the latest dmg file but Cloudflare
  # protections prevent us from fetching it, so it must be checked manually:
  # https://www.elektron.se/support-downloads/overbridge
  livecheck do
    skip "Cannot be fetched due to Cloudflare protections"
  end

  depends_on :macos

  pkg "Elektron Overbridge Installer #{version}.pkg"

  uninstall launchctl: [
              "asp.se.elektron.overbridge.coreaudio2",
              "se.elektron.overbridge.engine",
            ],
            quit:      "se.elektron.OverbridgeEngine",
            pkgutil:   "se.elektron.overbridge.*",
            delete:    "/Applications/Elektron"

  zap trash: [
    "~/Library/Application Support/Elektron Overbridge",
    "~/Library/Logs/Elektron Overbridge",
    "~/Library/Preferences/se.elektron.OverbridgeEngine.plist",
  ]
end
