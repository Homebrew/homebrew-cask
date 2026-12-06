cask "font-sf-mono" do
  version :latest
  sha256 :no_check

  url "https://devimages-cdn.apple.com/design/resources/download/SF-Mono.dmg"
  name "San Francisco Mono"
  name "SF Mono"
  desc "Monospaced San Francisco typeface for code and terminals"
  homepage "https://developer.apple.com/fonts/"

  depends_on :macos

  pkg "SF Mono Fonts.pkg"

  uninstall pkgutil: "com.apple.pkg.SFMonoFonts"

  zap :not_required
end
