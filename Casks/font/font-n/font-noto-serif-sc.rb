cask "font-noto-serif-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifsc/NotoSerifSC%5Bwght%5D.ttf"
  name "Noto Serif SC"
  desc "Serif typeface for Simplified Chinese"
  homepage "https://fonts.google.com/specimen/Noto+Serif+SC"

  font "NotoSerifSC[wght].ttf"

  zap :not_required
end
