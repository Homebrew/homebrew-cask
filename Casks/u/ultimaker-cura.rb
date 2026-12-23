cask "ultimaker-cura" do
  arch arm: "ARM64", intel: "X64"

  version "5.14.1"
  sha256 arm:   "9c0e722f2ee3d77ceca984b39f341cc62c7284ea3ffd8836776ffdd6f034f3c5",
         intel: "dc9c0dbde7a7d84f59a0fa042d34503e2cbf858933fcd2d0fdbdacc39afe6aa3"

  release_version = version.csv.second || version.csv.first
  url "https://github.com/Ultimaker/Cura/releases/download/#{release_version}/UltiMaker-Cura-#{version.csv.first}-macos-#{arch}.dmg"
  name "UltiMaker Cura"
  name "Cura"
  desc "3D printer and slicing GUI"
  homepage "https://ultimaker.com/software/ultimaker-cura"

  livecheck do
    url :url
    regex(/^(\d+(?:\.\d+)+)/i)
    strategy :github_latest do |json, regex|
      tag = json["tag_name"]&.sub(/^\D+/, "")
      match = tag&.match(regex)
      next if match.blank?

      [match[1], tag].uniq.join(",")
    end
  end

  depends_on :macos

  app "UltiMaker Cura.app"

  uninstall quit: "nl.ultimaker.cura.dmg"

  zap trash: [
    "~/.cura",
    "~/Library/Application Support/cura",
    "~/Library/Caches/Ultimaker B.V./Ultimaker-Cura",
    "~/Library/Logs/cura",
    "~/Library/Preferences/nl.ultimaker.cura.dmg.plist",
    "~/Library/Preferences/nl.ultimaker.cura.plist",
    "~/Library/Saved Application State/nl.ultimaker.cura.dmg.savedState",
  ]
end
