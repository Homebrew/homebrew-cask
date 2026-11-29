cask "font-long-cang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/longcang/LongCang-Regular.ttf"
  name "Long Cang"
  desc "Informal script typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Long+Cang"

  font "LongCang-Regular.ttf"

  zap :not_required
end
