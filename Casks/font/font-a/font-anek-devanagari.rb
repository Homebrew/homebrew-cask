cask "font-anek-devanagari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekdevanagari/AnekDevanagari%5Bwdth%2Cwght%5D.ttf"
  name "Anek Devanagari"
  desc "Humanist sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Devanagari"

  font "AnekDevanagari[wdth,wght].ttf"

  zap :not_required
end
