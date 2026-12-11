cask "paper" do
  version "5.6.6,72,41c335f00e833e"
  sha256 "41c335f00e833e5e6f608c55a8efcb3cc5e714d28b429cc4fc48507f27f6c201"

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
