cask "font-asta-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/astasans/AstaSans%5Bwght%5D.ttf"
  name "Asta Sans"
  desc "Grotesque sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Asta+Sans"

  font "AstaSans[wght].ttf"

  zap :not_required
end
