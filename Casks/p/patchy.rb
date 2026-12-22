cask "patchy" do
  version "1.59"
  sha256 "1f5b254dce9f68f067c88c8fcc9702ce404e7d1fe8c0168a2a404436c7b73a7c"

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
