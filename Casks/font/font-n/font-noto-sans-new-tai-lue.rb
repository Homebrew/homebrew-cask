cask "font-noto-sans-new-tai-lue" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnewtailue/NotoSansNewTaiLue%5Bwght%5D.ttf"
  name "Noto Sans New Tai Lue"
  desc "Sans serif typeface for New Tai Lue"
  homepage "https://fonts.google.com/specimen/Noto+Sans+New+Tai+Lue"

  font "NotoSansNewTaiLue[wght].ttf"

  zap :not_required
end
