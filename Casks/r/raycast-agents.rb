cask "raycast-agents" do
  version "0.12.1.0,55396878ca5"
  sha256 "72f8e19f25a7a93cc437fd47b30fbaba1d9088e30f9fb4f47c149ac3ed334d42"

  url "https://agents-r2.raycast-releases.com/RaycastAgents_#{version.csv.first}_#{version.csv.second}_arm64.dmg"
  name "Raycast Agents"
  desc "Code and get work done with AI agents"
  homepage "https://www.raycast.com/agents"

  livecheck do
    url "https://agents.raycast-releases.com/releases/latest?platform=macos&architecture=arm64"
    regex(/RaycastAgents[._-]v?(\d+(?:\.\d+)+)[._-](\h+)[._-]arm64\.dmg/i)
    strategy :json do |json, regex|
      match = json["download_url"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Raycast Agents.app"

  uninstall launchctl: [
              "com.raycast.agents.updater",
              "com.raycast.agents.updater.daemon",
            ],
            quit:      "com.raycast.agents"

  zap trash: [
    "~/.config/raycast-agents",
    "~/Library/Application Support/com.raycast.agents",
    "~/Library/Application Support/CrashReporter/Raycast Agents Updater_*.plist",
    "~/Library/Caches/com.raycast.agents",
    "~/Library/Caches/com.raycast.agents.updater",
    "~/Library/Caches/Raycast Agents Updater",
    "~/Library/Caches/SentryCrash/Raycast Agents Updater",
    "~/Library/Caches/SentryCrash/Raycast Agents",
    "~/Library/Logs/com.raycast.agents",
    "~/Library/Preferences/com.raycast.agents.plist",
    "~/Library/WebKit/com.raycast.agents",
  ]
end
