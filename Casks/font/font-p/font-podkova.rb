cask "font-podkova" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/podkova/Podkova%5Bwght%5D.ttf"
  name "Podkova"
  desc "Serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Podkova"

  font "Podkova[wght].ttf"

  zap :not_required
end
