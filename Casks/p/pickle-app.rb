cask "pickle-app" do
  version "1.1.10,202612200324"
  sha256 "e73a6bdd3d64ea3d8e7663a73fccd3b9e7114830c9f69811d20778ec6b1ed6cd"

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
