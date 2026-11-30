cask "font-noto-sans-cham" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscham/NotoSansCham%5Bwght%5D.ttf"
  name "Noto Sans Cham"
  desc "Sans serif typeface for Cham"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Cham"

  font "NotoSansCham[wght].ttf"

  zap :not_required
end
