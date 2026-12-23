cask "creality-print" do
  arch arm: "arm64", intel: "x86_64"

  version "7.3.3.6461"
  sha256 arm:   "fdcf9b3ebf211d7f59fb9e30048994f2696a56b64afb19015c3e45de9e337dc3",
         intel: "1f55a60a47e5c08d00d769932f4639166c16b1eaaeccc846089510f6b9092fa8"

  release_tag = version.csv.second || version.major_minor_patch
  url "https://github.com/CrealityOfficial/CrealityPrint/releases/download/v#{release_tag}/CrealityPrint-#{version.csv.first}-macx-#{arch}-Release.dmg"
  name "Creality Print"
  desc "Slicer and cloud services for some Creality FDM 3D printers"
  homepage "https://www.creality.com/pages/download-software"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/Creality[._-]?Print[._-]v?(\d+(?:\.\d+)+)[._-]macx[._-]#{arch}[._-]Release\.dmg}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next unless match

        if Version.new(match[2]).major_minor_patch.to_s == match[1]
          match[2]
        else
          "#{match[2]},#{match[1]}"
        end
      end
    end
  end

  depends_on :macos

  app "Creality Print.app"

  uninstall launchctl: "application.com.creality.crealityprint.*"

  zap trash: [
    "~/Library/Application Support/Creality",
    "~/Library/Caches/com.creality.crealityprint",
    "~/Library/Caches/Creality",
    "~/Library/Preferences/com.creality.crealityprint.plist",
    "~/Library/Saved Application State/com.creality.crealityprint.savedState",
    "~/Library/WebKit/com.creality.crealityprint",
  ]
end
