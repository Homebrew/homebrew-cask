cask "font-maname" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/maname/Maname-Regular.ttf"
  name "Maname"
  desc "Serif typeface for Sinhala and Latin"
  homepage "https://fonts.google.com/specimen/Maname"

  font "Maname-Regular.ttf"

  zap :not_required
end
