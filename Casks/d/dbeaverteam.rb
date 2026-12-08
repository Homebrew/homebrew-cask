cask "dbeaverteam" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:   "726768f07e7a088be03f2272215166064aba341abdd2bc70bc6ded453b0f37aa",
         intel: "0fb1cf8077a167d207462739a4164ec19177b3b5875682c4b48729fd8690be6b"

  url "https://downloads.dbeaver.net/team/#{version}/dbeaver-te-#{version}-macos-#{arch}.dmg"
  name "DBeaver Team Edition"
  desc "Universal database tool and SQL client"
  homepage "https://dbeaver.com/dbeaver-team-edition"

  livecheck do
    url "https://dbeaver.com/product/dbeaver-te-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  depends_on :macos

  app "DBeaverTeam.app"

  uninstall signal: ["TERM", "com.dbeaver.product.team"]

  zap trash: [
    "~/Library/DBeaverData",
    "~/Library/Preferences/com.dbeaver.product.team.plist",
    "~/Library/Saved Application State/com.dbeaver.product.team.savedState",
  ]
end
