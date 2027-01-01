cask "mediary-scout" do
  version "2027.01.01,2027.101.0"
  sha256 "ee255ba152838df30a36c9223d251a6a7ace3f0a8653406ce4f91c1724072b2c"

  url "https://github.com/fancydirty/mediary-scout/releases/download/v#{version.csv.first}/Mediary.Scout-#{version.csv.second}-arm64.dmg"
  name "Mediary Scout"
  desc "Media library and video player for cloud drives"
  homepage "https://mediaryscout.app/"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/Mediary[._-]Scout[._-]v?(\d+(?:\.\d+)+)[._-]arm64\.dmg$}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Mediary Scout.app"

  zap trash: [
    "~/Library/Application Support/@media-track/desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/sbs.dirtyfancy.mediary-scout.sfl*",
    "~/Library/Caches/sbs.dirtyfancy.mediary-scout",
    "~/Library/Preferences/sbs.dirtyfancy.mediary-scout.plist",
  ]
end
