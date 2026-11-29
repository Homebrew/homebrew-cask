cask "font-noto-serif-hk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifhk/NotoSerifHK%5Bwght%5D.ttf"
  name "Noto Serif HK"
  desc "Serif typeface for Hong Kong Chinese"
  homepage "https://fonts.google.com/specimen/Noto+Serif+HK"

  font "NotoSerifHK[wght].ttf"

  zap :not_required
end
