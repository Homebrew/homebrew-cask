cask "font-sf-georgian" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Georgian.dmg"
  name "San Francisco Georgian"
  name "SF Georgian"
  desc "San Francisco system typeface for Georgian"
  homepage "https://developer.apple.com/fonts"

  depends_on :macos

  pkg "SF Georgian Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFGeorgianFonts"

  zap :not_required
end
