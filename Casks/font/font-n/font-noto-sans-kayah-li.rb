cask "font-noto-sans-kayah-li" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskayahli/NotoSansKayahLi%5Bwght%5D.ttf"
  name "Noto Sans Kayah Li"
  desc "Sans serif typeface for Kayah Li"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Kayah+Li"

  font "NotoSansKayahLi[wght].ttf"

  zap :not_required
end
