cask "font-noto-sans-thai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansthai/NotoSansThai%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Thai"
  desc "Sans serif typeface for Thai"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Thai"

  font "NotoSansThai[wdth,wght].ttf"

  zap :not_required
end
