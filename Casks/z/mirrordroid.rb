cask "mirrordroid" do
  version "2.1.0"
  sha256 "50848aab89d3a09518fb58cbd6f73a952d2848bc7f992fa5dc6f52a5f0bab770"

  url "https://downloads.zaynstack.com/MirrorDroid-#{version}-arm64.dmg"
  name "MirrorDroid"
  desc "Mirror and control an Android phone"
  homepage "https://zaynstack.com/en/apps/mirrordroid/"

  livecheck do
    url :homepage
    regex(/MirrorDroid[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "MirrorDroid.app"

  zap trash: [
    "~/Library/Application Support/MirrorDroid",
    "~/Library/Preferences/com.zaynstack.mirrordroid.plist",
  ]
end
