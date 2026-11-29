cask "font-noto-serif-malayalam" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifmalayalam/NotoSerifMalayalam%5Bwght%5D.ttf"
  name "Noto Serif Malayalam"
  desc "Serif typeface for Malayalam"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Malayalam"

  font "NotoSerifMalayalam[wght].ttf"

  zap :not_required
end
