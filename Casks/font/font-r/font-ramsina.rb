cask "font-ramsina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ramsina/Ramsina-Regular.ttf"
  name "Ramsina"
  desc "Transitional serif typeface for Syriac and Latin"
  homepage "https://fonts.google.com/specimen/Ramsina"

  font "Ramsina-Regular.ttf"

  zap :not_required
end
