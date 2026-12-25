cask "popo" do
  arch arm: "arm", intel: "intel"

  on_arm do
    version "4.39.0,1798180797988"
    sha256 "095e5daf165dbf2c8d80898f1713a3cb71e36b0ede3114d85e6d43aca4c8dcbf"
  end
  on_intel do
    version "4.39.0,1798180806324"
    sha256 "b951e718234b3c144ed6383ac296b4a2834ba2e4ad4839712f629735002e08fe"
  end

  url "https://popo.netease.com/file/popomac/POPO-setup_#{version.csv.first}_#{arch}_prod_#{version.csv.second}.dmg"
  name "NetEase POPO"
  desc "Instant messaging platform"
  homepage "https://popo.netease.com/"

  livecheck do
    url "https://popo.netease.com/api/open/jsonp/check_version?device=4&callback=callback"
    regex(/POPO[._-]setup[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}[._-]prod[._-](\d+)\.dmg/i)
    strategy :page_match do |page, regex|
      json_regex = /callback\((.+)\)/i

      match = page.match(json_regex)
      next if match.blank?

      json = Homebrew::Livecheck::Strategy::Json.parse_json(match[1])
      match = json.dig("data", "#{arch}Url")&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :ventura

  app "popo_mac.app"

  uninstall quit: "com.netease.game.popo"

  zap trash: [
    "~/Library/Application Support/com.netease.game.popo",
    "~/Library/Application Support/Netease/Popo",
    "~/Library/Caches/com.netease.game.popo",
    "~/Library/Containers/com.netease.game.popo",
    "~/Library/HTTPStorages/com.netease.game.popo",
    "~/Library/Preferences/com.netease.game.popo.plist",
    "~/Library/Saved Application State/com.netease.game.popo.savedState",
    "~/Library/WebKit/com.netease.game.popo",
  ]
end
