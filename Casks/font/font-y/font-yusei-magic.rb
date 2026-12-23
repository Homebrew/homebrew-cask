cask "font-yusei-magic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yuseimagic/YuseiMagic-Regular.ttf"
  name "Yusei Magic"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Yusei+Magic"

  font "YuseiMagic-Regular.ttf"

  zap :not_required
end
