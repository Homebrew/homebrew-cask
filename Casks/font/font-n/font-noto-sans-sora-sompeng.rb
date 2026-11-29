cask "font-noto-sans-sora-sompeng" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssorasompeng/NotoSansSoraSompeng%5Bwght%5D.ttf"
  name "Noto Sans Sora Sompeng"
  desc "Sans serif typeface for Sora Sompeng"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Sora+Sompeng"

  font "NotoSansSoraSompeng[wght].ttf"

  zap :not_required
end
