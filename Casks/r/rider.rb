cask "rider" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.99"
  sha256 arm:   "a81343a8ea95f2733638ce467e794b7add667f1c8ae33886a43b718a85b496f6",
         intel: "560951ddb90bae9d7646a101017c2adbc700f1ec2730fc9dc1d7343dd0d3c51a"

  url "https://download.jetbrains.com/rider/JetBrains.Rider-#{version.csv.first}#{arch}.dmg"
  name "JetBrains Rider"
  desc ".NET IDE"
  homepage "https://www.jetbrains.com/rider/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=RD&latest=true&type=release"
    strategy :json do |json|
      json["RD"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "Rider.app"
  command_wrapper "rider",
                  executable: "#{appdir}/Rider.app/Contents/MacOS/rider"

  uninstall quit: "com.jetbrains.rider"

  zap trash: [
    "~/Library/Application Support/Rider#{version.major_minor}",
    "~/Library/Caches/Rider#{version.major_minor}",
    "~/Library/Logs/Rider#{version.major_minor}",
    "~/Library/Preferences/com.jetbrains.rider.plist",
    "~/Library/Preferences/jetbrains.rider.71e559ef.plist",
    "~/Library/Preferences/Rider#{version.major_minor}",
    "~/Library/Saved Application State/com.jetbrains.rider.savedState",
  ]
end
