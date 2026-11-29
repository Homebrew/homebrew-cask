cask "font-literata" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/literata"
  name "Literata"
  desc "Transitional serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Literata"

  font "Literata-Italic[opsz,wght].ttf"
  font "Literata[opsz,wght].ttf"

  zap :not_required
end
