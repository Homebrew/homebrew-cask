cask "font-noto-serif-kr" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifkr/NotoSerifKR%5Bwght%5D.ttf"
  name "Noto Serif KR"
  desc "Serif typeface for Korean"
  homepage "https://fonts.google.com/specimen/Noto+Serif+KR"

  font "NotoSerifKR[wght].ttf"

  zap :not_required
end
