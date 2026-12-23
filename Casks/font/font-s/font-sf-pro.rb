cask "font-sf-pro" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg"
  name "San Francisco Pro"
  name "SF Pro"
  desc "San Francisco system typeface for Apple platforms"
  homepage "https://developer.apple.com/fonts/"

  depends_on :macos

  pkg "SFProFonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFProFonts"

  zap :not_required
end
