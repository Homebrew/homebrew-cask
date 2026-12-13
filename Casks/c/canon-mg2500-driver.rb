cask "canon-mg2500-driver" do
  version "16.91.1.0,06,0100011526,6"
  sha256 "83618ea9cef5954c09ed2a7db9a042799bce6f5058168bed22b9b4f829d4397f"

  url "https://gdlp01.c-wss.com/gds/#{version.csv.fourth}/#{version.csv.third}/#{version.csv.second}/mcpd-mac-mg2500-#{version.csv.first.dots_to_underscores}-ea21_3.dmg"
  name "Canon PIXMA driver"
  desc "CUPS driver for Canon PIXMA MG2500 series"
  homepage "https://ij.manual.canon/ij/webmanual/Manual/M/MG2500%20series/EN/CNT/Top.html"

  livecheck do
    url "https://pdisp01.c-wss.com/gdl/WWUFORedirectTarget.do?id=MDEwMDAxMTUyNjA2&cmp=ACY&lang=EN"
    regex(%r{(\d+)/(\d+)/(\d+)/mcpd-mac-mg2500-(\d+(?:_\d+)+)-ea21_3\.dmg}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      release_version = match[4].tr("_", ".")
      "#{release_version},#{match[3]},#{match[2]},#{match[1]}"
    end
  end

  depends_on :macos

  # The pkg is often inconsistently named comparatively to the url version
  rename "PrinterDriver_MG2500 series*.pkg", "PrinterDriver_MG2500 series.pkg"

  pkg "PrinterDriver_MG2500 series.pkg"

  uninstall pkgutil: "jp.co.canon.pkg.MG2500-*",
            delete:  "/Library/Printers/PPDs/Contents/Resources/CanonIJMG2500series.ppd.gz"

  zap trash: "/Library/Caches/Canon"
end
