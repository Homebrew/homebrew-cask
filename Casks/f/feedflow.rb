cask "feedflow" do
  url_end = on_system_conditional macos: ".dmg", linux: "-x86_64.AppImage"

  version "1.23.0,all"
  sha256 arm:          "ac735a8cd871ddb4721d642f5e898daad55ab92d2028661b57e07ef4a7d35260",
         x86_64_linux: "f69dc4f43f87d5ecdda2e886f00c18f00692bd63813a61086c62a5375ec9a7e2"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :monterey

    app "FeedFlow.app"

    zap trash: [
      "~/Library/Application Support/FeedFlow",
      "~/Library/Preferences/com.prof18.feedflow.plist",
      "~/Library/Saved Application State/com.prof18.feedflow.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "FeedFlow-#{version.csv.first}-x86_64.AppImage", target: "FeedFlow.AppImage"

    zap trash: [
      "~/.local/share/FeedFlow",
      "~/.local/share/icons/hicolor/512x512/apps/com.prof18.feedflow.png",
    ]
  end

  url "https://github.com/prof18/feed-flow/releases/download/#{version.csv.first}-#{version.csv.second}/FeedFlow-#{version.csv.first}#{url_end}"
  name "FeedFlow"
  desc "RSS reader"
  homepage "https://www.feedflow.dev/"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)(?:[._-](.+))?/[^/]+\.dmg$}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next unless match

        match.values_at(1, 2).compact_blank.join(",")
      end
    end
  end
end
