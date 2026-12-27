cask "universal-media-server" do
  arch arm: "arm", intel: "x86_64"

  version "15.11.0"
  sha256 arm:   "b0b59ca23acb2cee47b53b42675e3c11f959b25e9398f36aea42e912374ecee7",
         intel: "6d5563ed3f458b065ce17d451e769d0e343f93266fd940f5a22e3116b68f6841"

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
