cask "font-piazzolla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/piazzolla"
  name "Piazzolla"
  desc "Serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Piazzolla"

  font "Piazzolla-Italic[opsz,wght].ttf"
  font "Piazzolla[opsz,wght].ttf"

  zap :not_required
end
