cask "font-yuji-syuku" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yujisyuku/YujiSyuku-Regular.ttf"
  name "Yuji Syuku"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Yuji+Syuku"

  font "YujiSyuku-Regular.ttf"

  zap :not_required
end
