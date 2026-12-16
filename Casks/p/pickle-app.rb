cask "pickle-app" do
  version "1.1.9,202612162101"
  sha256 "2d32676b0425244b3afb77c6b90380fe9c680baba4852e9be929d6bb3ad133f7"

  url "https://downloads.pickle.com/prod/macos/arm64/#{version.csv.second}/Pickle-#{version.csv.first}-Installer.dmg"
  name "Pickle"
  desc "Personal AI agent"
  homepage "https://pickle.com/"

  livecheck do
    url "https://pickle.com/download/mac"
    regex(%r{/arm64/(\d+)/Pickle[._-]v?(\d+(?:\.\d+)+)[._-]Installer\.dmg$}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      "#{match[2]},#{match[1]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Pickle.app"

  zap trash: [
    "~/Library/Application Scripts/Z4W7D32JN6.com.pickle.desktop",
    "~/Library/Application Support/com.pickle.desktop",
    "~/Library/Group Containers/Z4W7D32JN6.com.pickle.desktop",
    "~/Library/Preferences/com.pickle.desktop.plist",
  ]
end
