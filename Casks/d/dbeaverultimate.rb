cask "dbeaverultimate" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:   "63ab35a1923ea06904aa6fb37e3426a64607ad062359b7ec48d0fe965a617197",
         intel: "a77ce3bc8acc92994ea93c67562ddc247d610543834c59f67e56b4b30a4a3ce2"

  url "https://downloads.dbeaver.net/ultimate/#{version}/dbeaver-ue-#{version}-macos-#{arch}.dmg"
  name "DBeaver Ultimate Edition"
  desc "Universal database tool and SQL client"
  homepage "https://dbeaver.com/dbeaver-ultimate/"

  livecheck do
    url "https://dbeaver.com/product/dbeaver-ue-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  depends_on :macos

  app "DBeaverUltimate.app"

  uninstall signal: ["TERM", "com.dbeaver.product.ultimate"]

  zap trash: [
    "~/Library/DBeaverData",
    "~/Library/Preferences/com.dbeaver.product.ultimate.plist",
    "~/Library/Saved Application State/com.dbeaver.product.ultimate.savedState",
  ]
end
