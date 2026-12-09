cask "attachecase" do
  version "4.2.1"
  sha256 "24cae251e12d8c673b8b22f137f39cb7c4fb2c4a317074fee6090c03e81696f4"

  url "https://hibara.jp/d/attachecase/mac/#{version.no_dots}/AtcMac#{version.no_dots}.zip"
  name "AttacheCase"
  desc "Utility for encrypting/decrypting files and directories"
  homepage "https://hibara.jp/software/attachecase/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/AtcMac(\d)(\d)(\d+)\.zip}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match.join(".") }
    end
  end

  depends_on :macos

  app "AttacheCase.app"

  zap trash: [
    "~/Library/Application Scripts/dev.hibara.attachecase",
    "~/Library/Containers/dev.hibara.attachecase",
  ]

  caveats do
    requires_rosetta
  end
end
