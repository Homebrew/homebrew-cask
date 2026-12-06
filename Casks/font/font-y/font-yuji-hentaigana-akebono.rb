cask "font-yuji-hentaigana-akebono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yujihentaiganaakebono/YujiHentaiganaAkebono-Regular.ttf"
  name "Yuji Hentaigana Akebono"
  desc "Informal script typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Yuji+Hentaigana+Akebono"

  font "YujiHentaiganaAkebono-Regular.ttf"

  zap :not_required
end
