cask "font-noto-sans-warang-citi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanswarangciti/NotoSansWarangCiti-Regular.ttf"
  name "Noto Sans Warang Citi"
  desc "Sans serif typeface for Warang Citi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Warang+Citi"

  font "NotoSansWarangCiti-Regular.ttf"

  zap :not_required
end
