cask "dbeaverlite" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:   "85081813d358fd545347cda9968065ccf08cfa59dae9861fe6b7527cd0c1e8bd",
         intel: "3098a3e09734853f96bbb1d976ae1850aeb7798c81d3a3df619952993693835c"

  url "https://downloads.dbeaver.net/lite/#{version}/dbeaver-le-#{version}-macos-#{arch}.dmg"
  name "DBeaver Lite Edition"
  desc "Universal database tool and SQL client"
  homepage "https://dbeaver.com/dbeaver-lite/"

  livecheck do
    url "https://dbeaver.com/product/dbeaver-le-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  depends_on :macos

  app "DBeaverLite.app"

  uninstall signal: ["TERM", "com.dbeaver.product.lite"]

  zap trash: [
    "~/Library/DBeaverData",
    "~/Library/Preferences/com.dbeaver.product.lite.plist",
    "~/Library/Saved Application State/com.dbeaver.product.lite.savedState",
  ]
end
