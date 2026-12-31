cask "elyx" do
  version "1.0.4,e02f665d-b6c4-43e1-ba2c-919fa6d80ddc"
  sha256 "3efe5d2a4bbc763e71c020addf2584cedf824f02b06f1cc66f174cd61e474e75"

  url "https://updates.elyx.design/public/builds/#{version.csv.second}/Elyx-#{version.csv.first}-arm64.dmg"
  name "Elyx"
  desc "Design tool for user interfaces"
  homepage "https://elyx.design/"

  livecheck do
    url "https://updates.elyx.design/public/890bfdbe18a861eae8eb8d2a3ec8323a/latest-mac.yml"
    regex(%r{/builds/([^/]+)/Elyx[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg}i)
    strategy :electron_builder do |yaml, regex|
      yaml["files"]&.filter_map do |file|
        match = file["url"]&.match(regex)
        next if match.blank?

        "#{match[2]},#{match[1]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Elyx.app"
  binary "#{appdir}/Elyx.app/Contents/Resources/bin/elyx"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/design.elyx.app.sfl*",
        "~/Library/Application Support/Elyx",
        "~/Library/Caches/design.elyx.app",
        "~/Library/Caches/design.elyx.app.ShipIt",
        "~/Library/Caches/elyx-updater",
        "~/Library/Caches/Elyx/props-analyzer",
        "~/Library/Caches/Elyx/public",
        "~/Library/HTTPStorages/design.elyx.app",
        "~/Library/Logs/Elyx",
        "~/Library/Preferences/ByHost/design.elyx.app.ShipIt.*.plist",
        "~/Library/Preferences/design.elyx.app.plist",
      ],
      rmdir: "~/Library/Caches/Elyx"
end
