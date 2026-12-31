cask "patchy" do
  version "1.64"
  sha256 "5af7919228060c4d7c72b0a4851374199c00af95c1770daae2e3bf57b43f3fa8"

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
