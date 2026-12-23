cask "font-noto-sans-bassa-vah" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbassavah/NotoSansBassaVah%5Bwght%5D.ttf"
  name "Noto Sans Bassa Vah"
  desc "Sans serif typeface for Bassa Vah"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Bassa+Vah"

  font "NotoSansBassaVah[wght].ttf"

  zap :not_required
end
