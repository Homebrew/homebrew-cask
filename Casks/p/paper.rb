cask "paper" do
  version "5.6.5,71,f9947c843c7e65"
  sha256 "f9947c843c7e65a6222c055b4df1b45f878499dfbf4c0ea02c9dc763b8696a18"

  url "https://updates.paperapp.net/app/pap.er_v#{version.csv.first}_#{version.csv.second}_#{version.csv.third}.dmg"
  name "pap.er"
  desc "Pap.er, 4K 5K HD Wallpaper Application"
  homepage "https://www.paperapp.net/"

  livecheck do
    url "https://updates.paperapp.net/direct/appcast.xml"
    regex(%r{/pap\.er_v(\d+(?:\.\d+)+)_(\d+)_([0-9a-f]{14})\.dmg\z}i)
    strategy :sparkle do |item, regex|
      match = item.url&.match(regex)
      next unless match
      next if match[1] != item.short_version || match[2] != item.version

      match.captures.join(",")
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
