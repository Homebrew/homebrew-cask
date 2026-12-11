cask "sozoro" do
  version "1.218.1,393"
  sha256 "994b8c334541949c0b0cf011cc0eaf98da079e59c92dddb7141b930a864ee91c"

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
