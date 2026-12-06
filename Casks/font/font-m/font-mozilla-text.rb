cask "font-mozilla-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mozillatext/MozillaText%5Bwght%5D.ttf"
  name "Mozilla Text"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Mozilla+Text"

  font "MozillaText[wght].ttf"

  zap :not_required
end
