cask "deltawalker" do
  arch arm: "arm64", intel: "x64"

  version "3.2.1"
  sha256 arm:   "3723cf3e9e3dfca68c0e48ebb6524d14548b3d419e7f1a5ce71321ae4fcf6952",
         intel: "aaddadceb9318a089136a7f12f5c7c03edab1f54fc5c08871e2eef3169c72db3"

  url "https://deltawalker.s3.amazonaws.com/DeltaWalker-Classic-#{version}_macos-#{arch}.dmg"
  name "DeltaWalker"
  desc "Tool to compare and synchronise files and folders"
  homepage "https://www.deltawalker.com/"

  livecheck do
    url "https://www.deltawalker.com/download"
    regex(/href=.*?DeltaWalker[._-]Classic[._-]v?(\d+(?:\.\d+)+)_macos[._-]#{arch}\.dmg/i)
  end

  depends_on :macos

  app "DeltaWalker Classic.app"

  zap trash: [
    "~/Library/Caches/com.deltopia.DeltaWalker",
    "~/Library/Containers/com.deltopia.DeltaWalker",
    "~/Library/Preferences/com.deltopia.DeltaWalker.plist",
    "~/Library/Saved Application State/com.deltopia.DeltaWalker.savedState",
  ]
end
