cask "font-yuji-hentaigana-akari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yujihentaiganaakari/YujiHentaiganaAkari-Regular.ttf"
  name "Yuji Hentaigana Akari"
  desc "Informal script typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Yuji+Hentaigana+Akari"

  font "YujiHentaiganaAkari-Regular.ttf"

  zap :not_required
end
