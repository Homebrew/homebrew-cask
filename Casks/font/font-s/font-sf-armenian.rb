cask "font-sf-armenian" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Armenian.dmg"
  name "San Francisco Armenian"
  name "SF Armenian"
  desc "San Francisco system typeface for Armenian"
  homepage "https://developer.apple.com/fonts"

  depends_on :macos

  pkg "SF Armenian Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFArmenianFonts"

  zap :not_required
end
