cask "pickle-app" do
  version "1.1.8,202612142155"
  sha256 "90e0ca0d1586d6cee8291929b7ffa4803e142c0531a53187b9b233f8d7b39269"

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
