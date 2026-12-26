cask "deltawalker" do
  arch arm: "arm64", intel: "x64"

  version "3.2.0"
  sha256 arm:   "d9b910c3358f26e4be02a5ac37a469a851a80a6385c859d9dc9a0713d0cae635",
         intel: "343ad79a47353aa2e32944e5affe41d47332880e467ebebfc94b946062dd939d"

  url "https://deltawalker.s3.amazonaws.com/DeltaWalker-Classic-#{version}_macos-#{arch}.dmg"
  name "DeltaWalker Classic"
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
