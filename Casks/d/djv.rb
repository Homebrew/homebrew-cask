cask "djv" do
  version "3.8.0"
  sha256 "784aff06c94821c113de851366909a32681a678a8b55201e45c76fb827f78b11"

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
