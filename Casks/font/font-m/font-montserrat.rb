cask "font-montserrat" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/montserrat"
  name "Montserrat"
  desc "Geometric sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Montserrat"

  font "Montserrat-Italic[wght].ttf"
  font "Montserrat[wght].ttf"

  zap :not_required
end
