cask "font-new-york" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/NY.dmg"
  name "New York"
  name "NY"
  desc "Serif system typeface for Apple platforms"
  homepage "https://developer.apple.com/fonts/"

  depends_on :macos

  pkg "NY Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.NYFonts"

  zap :not_required
end
