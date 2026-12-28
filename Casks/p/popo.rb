cask "popo" do
  arch arm: "arm", intel: "intel"

  on_arm do
    version "4.39.1,1798468860790"
    sha256 "91671267d81b7605c0d6c3cc357bea8d1aa87b14d223e3040f25455fbf6f79ec"
  end
  on_intel do
    version "4.39.1,1798469177123"
    sha256 "3b514e5cb6fd68aabb07ad0c1a22e633fe6ed0ef3a11e5b2a8c089f0f477e010"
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
