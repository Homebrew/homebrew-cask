cask "font-yuji-mai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yujimai/YujiMai-Regular.ttf"
  name "Yuji Mai"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Yuji+Mai"

  font "YujiMai-Regular.ttf"

  zap :not_required
end
