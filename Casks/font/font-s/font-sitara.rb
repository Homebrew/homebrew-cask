cask "font-sitara" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sitara"
  name "Sitara"
  desc "Serif typeface for Devanagari and Latin with flared terminals"
  homepage "https://www.cdnfonts.com/sitara.font"

  font "Sitara-Bold.ttf"
  font "Sitara-BoldItalic.ttf"
  font "Sitara-Italic.ttf"
  font "Sitara-Regular.ttf"

  zap :not_required
end
