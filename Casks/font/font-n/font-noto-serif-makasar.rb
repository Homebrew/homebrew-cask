cask "font-noto-serif-makasar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifmakasar/NotoSerifMakasar-Regular.ttf"
  name "Noto Serif Makasar"
  desc "Serif typeface for Makasar"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Makasar"

  font "NotoSerifMakasar-Regular.ttf"

  zap :not_required
end
