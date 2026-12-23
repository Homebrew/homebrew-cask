cask "font-tiro-devanagari-sanskrit" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirodevanagarisanskrit"
  name "Tiro Devanagari Sanskrit"
  desc "Transitional serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Devanagari+Sanskrit"

  font "TiroDevanagariSanskrit-Italic.ttf"
  font "TiroDevanagariSanskrit-Regular.ttf"

  zap :not_required
end
