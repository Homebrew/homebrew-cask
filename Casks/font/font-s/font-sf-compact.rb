cask "font-sf-compact" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Compact.dmg"
  name "San Francisco Compact"
  name "SF Compact"
  desc "Compact San Francisco system typeface for watchOS"
  homepage "https://developer.apple.com/fonts/"

  depends_on :macos

  pkg "SFCompactFonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFCompactFonts"

  zap :not_required
end
