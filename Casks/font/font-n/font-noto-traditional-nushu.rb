cask "font-noto-traditional-nushu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nototraditionalnushu/NotoTraditionalNushu%5Bwght%5D.ttf"
  name "Noto Traditional Nushu"
  desc "Calligraphic typeface for the Nüshu script"
  homepage "https://fonts.google.com/specimen/Noto+Traditional+Nushu"

  font "NotoTraditionalNushu[wght].ttf"

  zap :not_required
end
