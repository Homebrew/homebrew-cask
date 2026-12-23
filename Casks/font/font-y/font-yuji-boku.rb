cask "font-yuji-boku" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yujiboku/YujiBoku-Regular.ttf"
  name "Yuji Boku"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Yuji+Boku"

  font "YujiBoku-Regular.ttf"

  zap :not_required
end
