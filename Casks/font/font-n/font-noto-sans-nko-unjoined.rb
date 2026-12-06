cask "font-noto-sans-nko-unjoined" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnkounjoined/NotoSansNKoUnjoined%5Bwght%5D.ttf"
  name "Noto Sans NKo Unjoined"
  desc "Sans serif typeface with unjoined N’Ko letters"
  homepage "https://fonts.google.com/specimen/Noto+Sans+NKo+Unjoined"

  font "NotoSansNKoUnjoined[wght].ttf"

  zap :not_required
end
