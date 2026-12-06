cask "font-bitter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bitter"
  name "Bitter"
  desc "Scotch Roman serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Bitter"

  font "Bitter-Italic[wght].ttf"
  font "Bitter[wght].ttf"

  zap :not_required
end
