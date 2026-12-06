cask "font-special-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/specialgothic/SpecialGothic%5Bwdth%2Cwght%5D.ttf"
  name "Special Gothic"
  desc "Grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Special+Gothic"

  font "SpecialGothic[wdth,wght].ttf"

  zap :not_required
end
