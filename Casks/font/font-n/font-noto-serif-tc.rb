cask "font-noto-serif-tc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoseriftc/NotoSerifTC%5Bwght%5D.ttf"
  name "Noto Serif TC"
  desc "Serif typeface for Traditional Chinese"
  homepage "https://fonts.google.com/specimen/Noto+Serif+TC"

  font "NotoSerifTC[wght].ttf"

  zap :not_required
end
