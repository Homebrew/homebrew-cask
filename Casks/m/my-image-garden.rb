cask "my-image-garden" do
  version "3.6.8a,07"
  sha256 "d84d1699069d3d37eadc8fc4038f9c9737de5b21e788b7c0a9d3f1e102017b02"

  url "https://gdlp01.c-wss.com/gds/2/0200006062/#{version.csv.second}/mmig-mac-#{version.csv.first.dots_to_underscores}-ea11.dmg"
  name "Canon My Image Garden"
  desc "Photo editing and printing tool"
  homepage "https://support-asia.canon-asia.com/?personal"

  livecheck do
    url "https://pdisp01.c-wss.com/gdl/WWUFORedirectTarget.do?id=MDIwMDAwNjA2MjA3&cmp=ACY&lang=EN"
    regex(%r{/([^/]+)/mmig-mac[._-]v?(\d+(?:[._]\d+)+[a-z]?)-ea11\.dmg}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      release_version = match[2].tr("_", ".")
      "#{release_version},#{match[1]}"
    end
  end

  depends_on :macos

  # The pkg name omits the letter suffix of the url version
  rename "My Image Garden V*.pkg", "My Image Garden.pkg"

  pkg "My Image Garden.pkg"

  uninstall quit:    "jp.co.canon.MyImageGarden",
            pkgutil: "jp.co.canon.MyImageGarden"

  zap trash: [
    "/Library/Caches/Canon",
    "~/Library/Application Scripts/jp.co.canon.ij.pesp.group",
    "~/Library/Application Scripts/jp.co.canon.MyImageGarden",
    "~/Library/Containers/jp.co.canon.MyImageGarden",
    "~/Library/Group Containers/jp.co.canon.ij.pesp.group",
  ]
end
