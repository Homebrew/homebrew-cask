cask "djv" do
  version "3.8.1"
  sha256 "ff98256ff2a5f8d98a554b48acf84961983ab563a5b86483af7887a45c922069"

  url "https://github.com/grizzlypeak3d/DJV/releases/download/#{version}/DJV-#{version}-macOS-arm64.dmg"
  name "DJV"
  desc "Review software for VFX, animation, and film production"
  homepage "https://grizzlypeak3d.github.io/DJV/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "djv.app"

  zap trash: [
        "~/Documents/DJV/djv.log",
        "~/Library/Application Support/DJV",
        "~/Library/Preferences/com.djv-sourceforge-net-*.plist",
      ],
      rmdir: "~/Documents/DJV"
end
