cask "font-merriweather" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/merriweather"
  name "Merriweather"
  desc "Serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Merriweather"

  font "Merriweather-Italic[opsz,wdth,wght].ttf"
  font "Merriweather[opsz,wdth,wght].ttf"

  zap :not_required
end
