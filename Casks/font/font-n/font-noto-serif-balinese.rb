cask "font-noto-serif-balinese" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifbalinese/NotoSerifBalinese-Regular.ttf"
  name "Noto Serif Balinese"
  desc "Serif typeface for Balinese"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Balinese"

  font "NotoSerifBalinese-Regular.ttf"

  zap :not_required
end
