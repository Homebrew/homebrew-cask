cask "font-tiro-gurmukhi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirogurmukhi"
  name "Tiro Gurmukhi"
  desc "Transitional serif typeface for Gurmukhi and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Gurmukhi"

  font "TiroGurmukhi-Italic.ttf"
  font "TiroGurmukhi-Regular.ttf"

  zap :not_required
end
