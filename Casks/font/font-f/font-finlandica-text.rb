cask "font-finlandica-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/finlandicatext"
  name "Finlandica Text"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Finlandica+Text"

  font "FinlandicaText-Italic[wght].ttf"
  font "FinlandicaText[wght].ttf"

  zap :not_required
end
