cask "longbridge-pro" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.4.1,ba8745c"
  sha256 arm:   "a957a2aa9f9530f5e1a635840dd2168fb2bb3decef15ed55aa91420fccf532ac",
         intel: "4b340a97cf356c395647a1265a74d78fc5d3c843c131be3b2d43d084efca266d"

  url "https://assets.lbkrs.com/github/release/longbridge-desktop/stable/longbridge-v#{version.csv.first}-g#{version.csv.second}-macos-#{arch}.dmg"
  name "Longbridge Pro"
  desc "Stock trading platform"
  homepage "https://longbridge.com/desktop"

  livecheck do
    url "https://assets.lbkrs.com/github/release/longbridge-desktop/stable/latest.json"
    regex(/longbridge[._-]v?(\d+(?:\.\d+)+)-g(\h+)-macos-#{arch}\.dmg/i)
    strategy :json do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["url"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on :macos

  app "Longbridge.app"

  uninstall quit: "com.longbridge.app.desktop"

  zap trash: [
    "~/Library/Application Support/Longbridge",
    "~/Library/Caches/com.longbridge.app.desktop",
    "~/Library/Caches/longbridge",
    "~/Library/Group Containers/45NG8MW7WK.com.longbridge.app.desktop",
    "~/Library/HTTPStorages/com.longbridge.app.desktop",
    "~/Library/Logs/Longbridge",
    "~/Library/Preferences/com.longbridge.app.desktop.plist",
    "~/Library/WebKit/com.longbridge.app.desktop",
  ]
end
