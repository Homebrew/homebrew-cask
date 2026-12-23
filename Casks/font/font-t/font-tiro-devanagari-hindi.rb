cask "font-tiro-devanagari-hindi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirodevanagarihindi"
  name "Tiro Devanagari Hindi"
  desc "Transitional serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Devanagari+Hindi"

  font "TiroDevanagariHindi-Italic.ttf"
  font "TiroDevanagariHindi-Regular.ttf"

  zap :not_required
end
