cask "patchy" do
  version "1.65"
  sha256 "29baafcd6e3b4be23f37d8e02d5af3c81216220c11aeadb89fc6b5d6a031be7a"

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
