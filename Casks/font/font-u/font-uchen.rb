cask "font-uchen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/uchen/Uchen-Regular.ttf"
  name "Uchen"
  desc "Modern-face serif typeface for Tibetan and Latin"
  homepage "https://fonts.google.com/specimen/Uchen"

  font "Uchen-Regular.ttf"

  zap :not_required
end
