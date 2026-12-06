cask "sozoro" do
  version "1.210.0,380"
  sha256 "36ff256bd1d5d0ea23d6e063ca01e950f65e977dbef72e0acba7e1ed526cb550"

  url "https://github.com/K9i-0/sozoro/releases/download/macos/v#{version.csv.first}%2B#{version.csv.second}/Sozoro-macos-v#{version.csv.first}.dmg"
  name "Sozoro"
  desc "Remote client for Codex and Claude coding agents"
  homepage "https://sozoro.k9i.app/"

  livecheck do
    url :url
    regex(%r{macos/v?(\d+(?:\.\d+)+)\+(\d+)$}i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Sozoro.app"

  zap trash: [
    "~/Library/Application Scripts/com.k9i.ccpocket",
    "~/Library/Application Support/com.k9i.ccpocket",
    "~/Library/Caches/com.k9i.ccpocket",
    "~/Library/Containers/com.k9i.ccpocket",
    "~/Library/HTTPStorages/com.k9i.ccpocket",
    "~/Library/Preferences/com.k9i.ccpocket.plist",
    "~/Library/Saved Application State/com.k9i.ccpocket.savedState",
  ]
end
