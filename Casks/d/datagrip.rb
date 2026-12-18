cask "datagrip" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.88"
  sha256 arm:   "9bda617e1162f734b9f5ecc5c60ea89014dcf9d261844f8c3a76ee6678320d02",
         intel: "60d5c9db405a305516dfd1dd098617b163a7b9f3fc5cba8467e1a88134bb13f5"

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
