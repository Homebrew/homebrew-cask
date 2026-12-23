cask "flrig" do
  version "2.0.13"
  sha256 "2ea6a81488dce4c9a645b2e11c42ef8087ff288820a690b53f474bfe376e1336"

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
