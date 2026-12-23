cask "font-noto-sans-thaana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansthaana/NotoSansThaana%5Bwght%5D.ttf"
  name "Noto Sans Thaana"
  desc "Sans serif typeface for Thaana"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Thaana"

  font "NotoSansThaana[wght].ttf"

  zap :not_required
end
