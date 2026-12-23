cask "font-tiro-devanagari-marathi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirodevanagarimarathi"
  name "Tiro Devanagari Marathi"
  desc "Transitional serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Devanagari+Marathi"

  font "TiroDevanagariMarathi-Italic.ttf"
  font "TiroDevanagariMarathi-Regular.ttf"

  zap :not_required
end
