cask "paper" do
  version "5.6.5,71,f9947c843c7e65"
  sha256 "f9947c843c7e65a6222c055b4df1b45f878499dfbf4c0ea02c9dc763b8696a18"

  url "https://updates.paperapp.net/app/pap.er_v#{version.csv.first}_#{version.csv.second}_#{version.csv.third}.dmg"
  name "pap.er"
  desc "Pap.er, 4K 5K HD Wallpaper Application"
  homepage "https://www.paperapp.net/"

  livecheck do
    url "https://updates.paperapp.net/direct/appcast.xml"
    regex(/pap\.er[._-]v?\d+(?:\.\d+)+[._-]\d+[._-](\h+)\.dmg/i)
    strategy :sparkle do |item, regex|
      match = item.url.match(regex)
      next if match.blank?

      "#{item.short_version},#{item.version},#{match[1]}"
    end
  end

  auto_updates true
  depends_on :macos

  app "pap.er.app"

  uninstall quit: "com.w.paper"

  zap trash: [
    "~/Library/Application Scripts/com.w.paper",
    "~/Library/Containers/com.w.paper",
    "~/Library/Containers/com.w.paper-LaunchAtLoginHelper",
  ]
end
