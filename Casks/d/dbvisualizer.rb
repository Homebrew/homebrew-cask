cask "dbvisualizer" do
  arch arm: "aarch64", intel: "x64"

  version "26.3.1"
  sha256 arm:   "5e77755fd1cbd87dc145f8b13fc62b231db94057aacb43ef6e960e27ff086860",
         intel: "ea4e2b91ea0b81da8e0bed3f54ab328d92189102df62e75bc99fa6451637216e"

  url "https://www.dbvis.com/product_download/dbvis-#{version}/media/dbvis_macos-#{arch}_#{version.dots_to_underscores}.dmg"
  name "DbVisualizer"
  desc "Database management and analysis tool"
  homepage "https://www.dbvis.com/"

  livecheck do
    url "https://www.dbvis.com/download/"
    regex(/href=.*?dbvis[._-](\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "DbVisualizer.app"

  uninstall quit: "com.dbvis.DbVisualizer"

  zap trash: [
    "~/.dbvis",
    "~/Library/Preferences/com.dbvis.DbVisualizer.plist",
    "~/Library/Saved Application State/com.dbvis.DbVisualizer.savedState",
  ]
end
