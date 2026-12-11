cask "clone-hero" do
  version "1.1.0.6169,-final"
  sha256 "59f3328eb926d5ae8b700b7d9d892f9a7cd9ea0f8942c96bdb409eb9c6712574"

  url "https://github.com/clonehero-game/releases/releases/download/v#{version.csv.first}#{version.csv.second}/CloneHero.v#{version.csv.first}#{version.csv.second}.dmg"
  name "Clone Hero"
  desc "Guitar Hero clone"
  homepage "https://clonehero.net/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)(.+)?$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next unless match

      match.values_at(1, 2).compact_blank.join(",")
    end
  end

  depends_on macos: :monterey

  app "Clone Hero.app"

  zap trash: [
    "~/Library/Application Support/com.srylain.CloneHero",
    "~/Library/Logs/srylain Inc_",
    "~/Library/Preferences/com.srylain.CloneHero.plist",
    "~/Library/Saved Application State/com.srylain.CloneHero.savedState",
  ]
end
