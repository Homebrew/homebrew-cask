cask "canon-mg2500-driver" do
  version "16.92.0.0,07,0100011526,6"
  sha256 "4272cb832cb15334f8047551437b7e8d2cc0dba0b67e67459a4be4c30c82edda"

  url "https://gdlp01.c-wss.com/gds/#{version.csv.fourth}/#{version.csv.third}/#{version.csv.second}/mcpd-mac-mg2500-#{version.csv.first.dots_to_underscores}-ea21_3.dmg"
  name "Canon PIXMA driver"
  desc "CUPS driver for Canon PIXMA MG2500 series"
  homepage "https://ij.manual.canon/ij/webmanual/Manual/M/MG2500%20series/EN/CNT/Top.html"

  livecheck do
    url "https://pdisp01.c-wss.com/gdl/WWUFORedirectTarget.do?id=MDEwMDAxMTUyNjA3&cmp=ABR&lang=EN"
    regex(%r{(\d+)/(\d+)/(\d+)/mcpd-mac-mg2500-(\d+(?:_\d+)+)-ea21_3\.dmg}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      release_version = match[4].tr("_", ".")
      "#{release_version},#{match[3]},#{match[2]},#{match[1]}"
    end
  end

  depends_on :macos

  pkg "PrinterDriver_MG2500 series_#{version.csv.first.no_dots}.pkg"

  uninstall pkgutil: "jp.co.canon.pkg.MG2500-*",
            delete:  "/Library/Printers/PPDs/Contents/Resources/CanonIJMG2500series.ppd.gz"

  zap trash: "/Library/Caches/Canon"
end
