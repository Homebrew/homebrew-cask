cask "duplicati" do
  arch arm: "arm64", intel: "x64"

  version "2.4.1.2,2026-11-30"
  sha256 arm:   "e3fcc3dbbc1899d65d42eb01219ed97a2d8515108d9b038a7ab7c6fcb84896f5",
         intel: "62e01a3639a2b318d92d892450cc5b27b52a8a1015a03acf4fc29bbfdac93a88"

  url "https://updates.duplicati.com/stable/duplicati-#{version.csv.first}_stable_#{version.csv.second}-osx-#{arch}-gui.dmg"
  name "Duplicati"
  desc "Store securely encrypted backups in the cloud"
  homepage "https://duplicati.com/"

  livecheck do
    url "https://updates.duplicati.com/stable/latest-v2.manifest"
    regex(/duplicati[._-]v?(\d+(?:\.\d+)+)[._-]stable[._-](\d+(?:[.-]\d+)+)[._-]osx[._-]#{arch}[._-]gui\.dmg/i)
    strategy :page_match do |page, regex|
      match = page.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :monterey

  app "Duplicati.app"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-aescrypt"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-backend-tool"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-cli"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-configure"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-database-tool"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-recovery-tool"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-secret-tool"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-server"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-server-util"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-source-tool"
  binary "#{appdir}/Duplicati.app/Contents/MacOS/duplicati-sync-tool"

  zap trash: [
    "~/.config/Duplicati",
    "~/Library/Application Support/Duplicati",
    "~/Library/Preferences/com.duplicati.app.plist",
  ]
end
