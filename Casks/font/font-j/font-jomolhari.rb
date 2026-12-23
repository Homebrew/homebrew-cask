cask "font-jomolhari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jomolhari/Jomolhari-Regular.ttf"
  name "Jomolhari"
  desc "Transitional serif typeface for Tibetan and Latin"
  homepage "https://fonts.google.com/specimen/Jomolhari"

  font "Jomolhari-Regular.ttf"

  zap :not_required
end
