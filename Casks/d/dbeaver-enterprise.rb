cask "dbeaver-enterprise" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:   "6ace6fd874900e35af05706d27bea0079d748f711967d95708b28ec9952fe5f2",
         intel: "3a79e01bfcadd47c98a2657f79a866b355c431724e09c11c90ae975c16655042"

  url "https://downloads.dbeaver.net/enterprise/#{version}/dbeaver-ee-#{version}-macos-#{arch}.dmg"
  name "DBeaver Enterprise Edition"
  desc "Universal database tool and SQL client"
  homepage "https://dbeaver.com/dbeaver-enterprise/"

  livecheck do
    url "https://dbeaver.com/product/dbeaver-ee-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  depends_on :macos

  app "DBeaverEE.app"

  uninstall signal: ["TERM", "com.dbeaver.product.enterprise"]

  zap trash: [
    "~/Library/DBeaverData",
    "~/Library/Preferences/com.dbeaver.product.enterprise.plist",
    "~/Library/Saved Application State/com.dbeaver.product.enterprise.savedState",
  ]
end
