cask "font-rubik" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rubik"
  name "Rubik"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik"

  font "Rubik-Italic[wght].ttf"
  font "Rubik[wght].ttf"

  zap :not_required
end
