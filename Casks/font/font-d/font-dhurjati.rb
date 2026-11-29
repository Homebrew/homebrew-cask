cask "font-dhurjati" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dhurjati/Dhurjati-Regular.ttf"
  name "Dhurjati"
  desc "Squarish sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Dhurjati"

  font "Dhurjati-Regular.ttf"

  zap :not_required
end
