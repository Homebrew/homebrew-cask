cask "font-adobe-blank" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/adobeblank/AdobeBlank-Regular.ttf"
  name "Adobe Blank"
  desc "Font that renders characters as blank glyphs for testing text rendering"
  homepage "https://fonts.google.com/specimen/Adobe+Blank"

  font "AdobeBlank-Regular.ttf"

  zap :not_required
end
