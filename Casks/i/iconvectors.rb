cask "iconvectors" do
  version "2.30.1"
  sha256 "512e9fa2b5a3bc252f10800b3796a0cea800d8e9760699a96e92c242b5f7e2be"

  url "https://www.axialis.com/downloads/Axialis-IconVectors-#{version.dots_to_hyphens}.dmg"
  name "Axialis IconVectors"
  desc "SVG icon and sprite editor"
  homepage "https://www.axialis.com/iconvectors/"

  livecheck do
    url "https://www.axialis.com/iconvectors/updates/macos/appcast.xml"
    strategy :sparkle, &:version
  end

  auto_updates true
  depends_on :macos

  pkg "Install Axialis IconVectors.pkg"

  uninstall quit:    "com.axialis.IconVectors",
            pkgutil: [
              "com.axialis.pkg.iconvectors",
              "com.axialis.pkg.iconvectors-data",
            ]

  zap trash: "~/Library/Caches/com.axialis.IconVectors"
end
