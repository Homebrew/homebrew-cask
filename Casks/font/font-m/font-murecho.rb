cask "font-murecho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/murecho/Murecho%5Bwght%5D.ttf"
  name "Murecho"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Murecho"

  font "Murecho[wght].ttf"

  zap :not_required
end
