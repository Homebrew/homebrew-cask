cask "font-noto-serif-kannada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifkannada/NotoSerifKannada%5Bwght%5D.ttf"
  name "Noto Serif Kannada"
  desc "Serif typeface for Kannada"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Kannada"

  font "NotoSerifKannada[wght].ttf"

  zap :not_required
end
