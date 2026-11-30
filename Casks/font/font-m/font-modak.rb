cask "font-modak" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/modak/Modak-Regular.ttf"
  name "Modak"
  desc "Display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Modak"

  font "Modak-Regular.ttf"

  zap :not_required
end
