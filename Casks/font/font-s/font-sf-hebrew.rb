cask "font-sf-hebrew" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Hebrew.dmg"
  name "San Francisco Hebrew"
  name "SF Hebrew"
  desc "San Francisco system typeface for Hebrew"
  homepage "https://developer.apple.com/fonts"

  depends_on :macos

  pkg "SF Hebrew Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFHebrewFonts"

  zap :not_required
end
