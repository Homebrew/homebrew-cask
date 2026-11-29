cask "font-noto-sans-syriac-western" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssyriacwestern/NotoSansSyriacWestern%5Bwght%5D.ttf"
  name "Noto Sans Syriac Western"
  desc "Sans serif typeface for Western Syriac"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Syriac+Western"

  font "NotoSansSyriacWestern[wght].ttf"

  zap :not_required
end
