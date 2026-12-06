cask "datagrip" do
  arch arm: "-aarch64"

  version "2026.3.1,263.8311.197"
  sha256 arm:   "7daf495068c745d423df5f55da69ed8b19734d7ea9b6b32e4b4b51b8e785fc53",
         intel: "082f2558f831ec18af5f9eb7d9c0eb9aca04312402df5dc84fe14207e423e95d"

  url "https://download.jetbrains.com/datagrip/datagrip-#{version.csv.first}#{arch}.dmg"
  name "DataGrip"
  desc "Databases and SQL IDE"
  homepage "https://www.jetbrains.com/datagrip/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=DG&latest=true&type=release"
    strategy :json do |json|
      json["DG"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "DataGrip.app"
  command_wrapper "datagrip",
                  executable: "#{appdir}/DataGrip.app/Contents/MacOS/datagrip"

  uninstall launchctl: "application.com.jetbrains.app.daemon.*",
            quit:      "com.jetbrains.datagrip"

  zap trash: [
    "~/Library/Application Support/JetBrains/DataGrip*",
    "~/Library/Caches/JetBrains/DataGrip*",
    "~/Library/Logs/JetBrains/DataGrip*",
    "~/Library/Preferences/com.jetbrains.datagrip.plist",
    "~/Library/Saved Application State/com.jetbrains.datagrip.savedState",
  ]
end
