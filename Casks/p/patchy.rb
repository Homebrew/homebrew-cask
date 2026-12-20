cask "patchy" do
  version "1.57"
  sha256 "00acc548c9cd27ea2de6740dd7a65f9a84f4abb5d11fe750e048f86ae4ce1522"

  url "https://github.com/SethRobinson/Patchy/releases/download/v#{version}/PatchyMacOS.dmg"
  name "Patchy"
  desc "Layered image editor"
  homepage "https://github.com/SethRobinson/Patchy"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Patchy.app"

  zap trash: [
        "~/Library/Application Support/RTsoft/Patchy",
        "~/Library/Preferences/com.rtsoft.patchy.plist",
        "~/Library/Saved Application State/com.rtsoft.patchy.savedState",
      ],
      rmdir: "~/Library/Application Support/RTsoft"
end
