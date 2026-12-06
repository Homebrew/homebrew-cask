cask "font-noto-emoji" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoemoji/NotoEmoji%5Bwght%5D.ttf"
  name "Noto Emoji"
  desc "Monochrome emoji typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Noto+Emoji"

  font "NotoEmoji[wght].ttf"

  zap :not_required
end
