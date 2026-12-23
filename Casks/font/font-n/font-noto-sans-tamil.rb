cask "font-noto-sans-tamil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstamil/NotoSansTamil%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Tamil"
  desc "Sans serif typeface for Tamil"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tamil"

  font "NotoSansTamil[wdth,wght].ttf"

  zap :not_required
end
