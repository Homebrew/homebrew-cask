cask "nextcloud-office" do
  version "9.3.10,0"
  sha256 "b7a4d090cb56ca1c4088db659b4f4227d59a58e9de935d7204f4a1d55058c59f"

  url "https://download.nextcloud.com/office/desktopeditors/#{version.csv.first}/#{version.csv.second}/Nextcloud-Office-DesktopEditors-#{version.csv.first}-#{version.csv.second}-macos-arm64.dmg"
  name "Nextcloud Office"
  desc "Desktop editors for documents, spreadsheets and presentations"
  homepage "https://nextcloud.com/office/"

  livecheck do
    url "https://github.com/nextcloud-releases/Office-DesktopEditors/releases/latest/download/nextcloud-office-appcast-macos.xml"
    regex(/Nextcloud[._-]Office[._-]DesktopEditors[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]macos[._-]arm64\.dmg/i)
    strategy :sparkle do |item, regex|
      match = item.url&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Nextcloud Office.app"

  zap trash: [
    "~/Library/Application Support/asc.nextcloud-office.Nextcloud-Office",
    "~/Library/Preferences/asc.nextcloud-office.Nextcloud-Office.plist",
  ]
end
