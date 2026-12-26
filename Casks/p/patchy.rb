cask "patchy" do
  version "1.62"
  sha256 "6b108d17504e36512fe18bd288b8b2ca97a35b60b2d21b573cd9cf324e0cc273"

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
