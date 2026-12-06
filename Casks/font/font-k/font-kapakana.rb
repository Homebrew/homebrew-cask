cask "font-kapakana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kapakana/Kapakana%5Bwght%5D.ttf"
  name "Kapakana"
  desc "Formal script typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Kapakana"

  font "Kapakana[wght].ttf"

  zap :not_required
end
