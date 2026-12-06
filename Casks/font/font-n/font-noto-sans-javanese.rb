cask "font-noto-sans-javanese" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansjavanese/NotoSansJavanese%5Bwght%5D.ttf"
  name "Noto Sans Javanese"
  desc "Sans serif typeface for Javanese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Javanese"

  font "NotoSansJavanese[wght].ttf"

  zap :not_required
end
