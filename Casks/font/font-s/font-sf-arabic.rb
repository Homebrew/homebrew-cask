cask "font-sf-arabic" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Arabic.dmg"
  name "San Francisco Arabic"
  name "SF Arabic"
  desc "San Francisco system typeface for Arabic"
  homepage "https://developer.apple.com/fonts"

  depends_on :macos

  pkg "SF Arabic Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFArabicFonts"

  zap :not_required
end
