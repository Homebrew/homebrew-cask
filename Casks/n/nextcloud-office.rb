cask "nextcloud-office" do
  version "9.3.8,0"
  sha256 "93845ab6af8873c187d23ba4a277df25bfd70cc6824936e6a817060044651fd3"

  url "https://download.nextcloud.com/office/desktopeditors/#{version.csv.first}/#{version.csv.second}/Nextcloud-Office-DesktopEditors-#{version.csv.first}-#{version.csv.second}-macos-arm64.dmg"
  name "Nextcloud Office"
  desc "Desktop editors for documents, spreadsheets and presentations"
  homepage "https://nextcloud.com/office/"

  livecheck do
    url "https://download.nextcloud.com/office/desktopeditors/latest/"
    regex(/href=.*?Nextcloud[._-]Office[._-]DesktopEditors[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]macos[._-]arm64\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Nextcloud Office.app"

  zap trash: [
    "~/Library/Application Support/asc.nextcloud-office.Nextcloud-Office",
    "~/Library/Preferences/asc.nextcloud-office.Nextcloud-Office.plist",
  ]
end
