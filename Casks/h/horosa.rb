cask "horosa" do
  version "3.16.0"
  sha256 "fcb642f7598cfff792f3c562b59f5e83d916e0dfbf03cf638951181dd664726c"

  url "https://github.com/Horace-Maxwell/Horosa-Web-App-comprehensively-improved-MacOS/releases/download/v#{version}/Horosa-Installer-macos-arm64-offline.pkg"
  name "Horosa"
  name "星阙"
  desc "Astrology and Chinese metaphysics workstation"
  homepage "https://github.com/Horace-Maxwell/Horosa-Web-App-comprehensively-improved-MacOS"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  pkg "Horosa-Installer-macos-arm64-offline.pkg"

  uninstall quit:    "com.horacedong.horosa",
            pkgutil: "com.horacedong.horosa",
            delete:  "/Applications/星阙.app"

  zap trash: [
    "~/Library/Application Support/com.horacedong.horosa",
    "~/Library/Caches/com.horacedong.horosa",
    "~/Library/Caches/horosa-run",
    "~/Library/Preferences/com.horacedong.horosa.plist",
    "~/Library/WebKit/com.horacedong.horosa",
  ]
end
