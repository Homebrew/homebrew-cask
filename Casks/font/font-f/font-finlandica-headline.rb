cask "font-finlandica-headline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/finlandicaheadline"
  name "Finlandica Headline"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Finlandica+Headline"

  font "FinlandicaHeadline-Italic[wght].ttf"
  font "FinlandicaHeadline[wght].ttf"

  zap :not_required
end
