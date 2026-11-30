cask "font-noto-sans-georgian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgeorgian/NotoSansGeorgian%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Georgian"
  desc "Sans serif typeface for Georgian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Georgian"

  font "NotoSansGeorgian[wdth,wght].ttf"

  zap :not_required
end
