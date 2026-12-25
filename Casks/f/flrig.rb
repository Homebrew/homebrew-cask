cask "flrig" do
  version "2.1.00"
  sha256 "7f96e31927a8798536a6782aef3d9e70423b182477d1ddeb0fbe09584acb15af"

  url "https://downloads.sourceforge.net/fldigi/fldigi/flrig-#{version}.dmg"
  name "flrig"
  desc "Ham radio rig control"
  homepage "https://www.w1hkj.org/"

  livecheck do
    url "https://sourceforge.net/projects/fldigi/rss?path=/flrig"
    regex(%r{url=.*?/flrig[._-]v?(\d+(?:\.\d+)+)[^"' >]*?\.dmg}i)
  end

  depends_on :macos

  app "flrig-#{version}.app"

  zap trash: "~/.flrig"
end
