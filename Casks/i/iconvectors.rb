cask "iconvectors" do
  version "2.30"
  sha256 "8f7be8fac634fcd95e0cdfcce114c111f2ccd807d2f78fd48d97b13e537946e3"

  url "https://www.axialis.com/downloads/Axialis-IconVectors-#{version.dots_to_hyphens}.dmg"
  name "Axialis IconVectors"
  desc "SVG icon and sprite editor"
  homepage "https://www.axialis.com/iconvectors/"

  livecheck do
    url "https://www.axialis.com/iconvectors/updates/macos/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true

  pkg "Install Axialis IconVectors.pkg"

  uninstall quit:    "com.axialis.IconVectors",
            pkgutil: [
              "com.axialis.pkg.iconvectors",
              "com.axialis.pkg.iconvectors-data",
            ]

  zap trash: "~/Library/Caches/com.axialis.IconVectors"
end
